import curses
import locale
from decimal import Decimal

from app.domain.entities import Product
from app.services.order_service import OrderService
from app.ui.admin.modals import confirm_dialog, prompt_input
from app.ui.screen import ensure_size
from app.ui.user.views import draw_kiosk, show_queue_screen, show_receipt_screen


class UserTUI:
    """Vim-style customer kiosk terminal interface."""

    def __init__(self, service: OrderService) -> None:
        self.service = service
        self.active_filter = 0
        self.cursor = 0
        self.cart: dict[int, tuple[Product, int]] = {}
        self.status_msg = "Welcome! Browse menu and add items to cart."
        self.status_is_error = False

    def run(self) -> None:
        locale.setlocale(locale.LC_ALL, "")
        curses.wrapper(self._main)

    def _main(self, stdscr: curses.window) -> None:
        curses.curs_set(0)
        stdscr.keypad(True)
        if curses.has_colors():
            curses.start_color()
            curses.use_default_colors()
            curses.init_pair(1, curses.COLOR_BLACK, curses.COLOR_CYAN)
            curses.init_pair(2, curses.COLOR_GREEN, -1)
            curses.init_pair(3, curses.COLOR_RED, -1)
            curses.init_pair(4, curses.COLOR_YELLOW, -1)
            curses.init_pair(5, curses.COLOR_BLACK, curses.COLOR_WHITE)

        while True:
            filters = self._build_filters()
            self.active_filter = max(0, min(self.active_filter, len(filters) - 1))
            menu_items = self._filtered_menu(filters[self.active_filter][0])
            self.cursor = max(0, min(self.cursor, len(menu_items) - 1)) if menu_items else 0

            draw_kiosk(
                stdscr,
                self.service,
                filters,
                self.active_filter,
                menu_items,
                self.cursor,
                self.cart,
                self.status_msg,
                self.status_is_error,
            )

            key = stdscr.get_wch()
            if key in ("q", "Q"):
                break
            elif key in ("\t", "l", curses.KEY_RIGHT):
                self.active_filter = (self.active_filter + 1) % len(filters)
                self.cursor = 0
            elif key in ("h", curses.KEY_LEFT):
                self.active_filter = (self.active_filter - 1) % len(filters)
                self.cursor = 0
            elif key in ("j", curses.KEY_DOWN) and menu_items:
                self.cursor = min(len(menu_items) - 1, self.cursor + 1)
            elif key in ("k", curses.KEY_UP) and menu_items:
                self.cursor = max(0, self.cursor - 1)
            elif key == "g":
                self.cursor = 0
            elif key == "G" and menu_items:
                self.cursor = len(menu_items) - 1
            elif key in ("\n", "\r", curses.KEY_ENTER, "a") and menu_items:
                self._add_with_prompt(stdscr, menu_items[self.cursor])
            elif key in ("+", "=") and menu_items:
                self._adjust_cart(menu_items[self.cursor], +1)
            elif key == "-" and menu_items:
                self._adjust_cart(menu_items[self.cursor], -1)
            elif key == "c":
                self._manage_cart(stdscr)
            elif key == "o":
                self._checkout(stdscr)
            elif key == "u":
                show_queue_screen(stdscr, self.service.get_today_queue())

    def _build_filters(self) -> list[tuple[object, str]]:
        filters: list[tuple[object, str]] = [("ALL", "All"), ("SETS", "Sets")]
        for cat in self.service.list_categories():
            filters.append((cat.id, cat.name))
        return filters

    def _filtered_menu(self, filter_key: object) -> list[Product]:
        all_items = self.service.list_menu()
        if filter_key == "ALL":
            return all_items
        if filter_key == "SETS":
            return [p for p in all_items if p.is_set]
        return [p for p in all_items if p.category_id == filter_key]

    def _set_status(self, msg: str, is_error: bool = False) -> None:
        self.status_msg = msg
        self.status_is_error = is_error

    def _add_with_prompt(self, stdscr: curses.window, product: Product) -> None:
        qty_str = prompt_input(stdscr, f"Quantity for {product.name}", default="1")
        if qty_str is None:
            return
        try:
            qty = int(qty_str.strip())
            if qty <= 0:
                raise ValueError("Quantity must be greater than 0")
            _, current = self.cart.get(product.id, (product, 0))
            self.cart[product.id] = (product, current + qty)
            self._set_status(f"Added {qty}x {product.name} to cart")
        except ValueError as exc:
            self._set_status(f"Error: {exc}", is_error=True)

    def _adjust_cart(self, product: Product, delta: int) -> None:
        _, current = self.cart.get(product.id, (product, 0))
        new_qty = current + delta
        if new_qty <= 0:
            self.cart.pop(product.id, None)
            self._set_status(f"Removed {product.name} from cart")
        else:
            self.cart[product.id] = (product, new_qty)
            self._set_status(f"{product.name}: x{new_qty} in cart")

    def _manage_cart(self, stdscr: curses.window) -> None:
        cart_cursor = 0
        while True:
            entries = list(self.cart.values())
            cart_cursor = max(0, min(cart_cursor, len(entries) - 1)) if entries else 0

            ensure_size(stdscr)
            stdscr.clear()
            h, w = stdscr.getmaxyx()
            stdscr.addstr(0, 0, " YOUR CART ", curses.color_pair(4) | curses.A_BOLD)
            stdscr.hline(1, 0, curses.ACS_HLINE, w)
            stdscr.addstr(
                2,
                1,
                f"{'Product':<32} {'Qty':>5} {'Unit':>10} {'Subtotal':>12}"[: max(0, w - 2)],
                curses.A_BOLD | curses.A_UNDERLINE,
            )

            if not entries:
                stdscr.addstr(4, 2, "(Cart is empty. Press 'q' to go back)", curses.A_DIM)
            else:
                max_rows = h - 6
                start = max(0, cart_cursor - max_rows + 1)
                for i, (prod, qty) in enumerate(entries[start : start + max_rows]):
                    attr = curses.color_pair(1) | curses.A_BOLD if start + i == cart_cursor else curses.A_NORMAL
                    sub = prod.price * qty
                    line = f"{prod.name[:32]:<32} {qty:>5} {prod.price:>10,.0f} {sub:>12,.0f}"
                    stdscr.addstr(3 + i, 1, line[: max(0, w - 2)].ljust(max(0, w - 2)), attr)

            total = sum((p.price * q for p, q in entries), Decimal("0"))
            if h >= 4:
                stdscr.addstr(h - 2, 1, f"Total: {total:,.0f} so'm"[: max(0, w - 2)], curses.color_pair(2) | curses.A_BOLD)
                help_line = " j/k:Move  +/-:Qty  e:Edit qty  d:Remove  x:Clear  o/Enter:Order  q/Esc:Back "
                stdscr.addstr(h - 1, 0, help_line[: max(0, w - 1)].ljust(max(0, w - 1)), curses.color_pair(5))
            stdscr.refresh()

            key = stdscr.get_wch()
            if key in ("q", "Q", "\x1b"):
                break
            elif key in ("j", curses.KEY_DOWN) and entries:
                cart_cursor = min(len(entries) - 1, cart_cursor + 1)
            elif key in ("k", curses.KEY_UP) and entries:
                cart_cursor = max(0, cart_cursor - 1)
            elif key in ("+", "=", "l", curses.KEY_RIGHT) and entries:
                prod, _ = entries[cart_cursor]
                self._adjust_cart(prod, +1)
            elif key in ("-", "h", curses.KEY_LEFT) and entries:
                prod, _ = entries[cart_cursor]
                self._adjust_cart(prod, -1)
            elif key == "e" and entries:
                prod, qty = entries[cart_cursor]
                qty_str = prompt_input(stdscr, f"Quantity for {prod.name}", default=str(qty))
                if qty_str is not None:
                    try:
                        new_qty = int(qty_str.strip())
                        if new_qty <= 0:
                            self.cart.pop(prod.id, None)
                        else:
                            self.cart[prod.id] = (prod, new_qty)
                    except ValueError:
                        pass
            elif key == "d" and entries:
                prod, _ = entries[cart_cursor]
                self.cart.pop(prod.id, None)
            elif key == "x" and entries:
                if confirm_dialog(stdscr, "Clear entire cart?"):
                    self.cart.clear()
            elif key in ("o", "\n", "\r", curses.KEY_ENTER) and entries:
                if self._checkout(stdscr):
                    break

    def _checkout(self, stdscr: curses.window) -> bool:
        if not self.cart:
            self._set_status("Cart is empty! Add items first.", is_error=True)
            return False

        total = sum((p.price * q for p, q in self.cart.values()), Decimal("0"))
        if not confirm_dialog(stdscr, f"Place order for {total:,.0f} so'm?"):
            return False

        try:
            payload = [(prod.id, qty) for prod, qty in self.cart.values()]
            order, _ = self.service.create_order_with_items(payload)
            details, receipt_total = self.service.get_receipt(order.id)
            self.cart.clear()
            self._set_status(f"Order #{order.order_number} placed!")
            show_receipt_screen(stdscr, order, details, receipt_total or Decimal("0"))
            return True
        except Exception as exc:
            self._set_status(f"Order failed: {exc}", is_error=True)
            return False
