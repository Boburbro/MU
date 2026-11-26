import curses
import locale
from typing import Optional

from app.domain.entities import Category, OrderSummary, Product
from app.services.admin_service import AdminService
from app.ui.admin.login import login_screen
from app.ui.admin.modals import (
    CANCELLED,
    confirm_dialog,
    parse_decimal,
    prompt_input,
    select_option,
)
from app.ui.admin.set_items_view import manage_set_items
from app.ui.admin.views import TABS, draw_main, show_order_details_modal
from app.ui.events import wait_for_event


class AdminTUI:
    """Vim-style terminal admin interface using curses."""

    def __init__(self, service: AdminService) -> None:
        self.service = service
        self.active_tab = 0
        self.cursor = 0
        self.status_msg = "Welcome! Navigate with j/k or arrow keys."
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

        if not login_screen(stdscr, self.service):
            return

        self._set_status("Logged in successfully!")
        self.service.watch_orders()
        # Order to keep selected when a new one shifts the list down.
        keep_order_id: Optional[int] = None

        while True:
            items = self._get_current_items()
            if keep_order_id is not None:
                self.cursor = next(
                    (i for i, item in enumerate(items) if item.id == keep_order_id),
                    self.cursor,
                )
                keep_order_id = None
            self.cursor = max(0, min(self.cursor, len(items) - 1)) if items else 0

            draw_main(
                stdscr,
                self.service,
                self.active_tab,
                self.cursor,
                items,
                self.status_msg,
                self.status_is_error,
            )
            key = wait_for_event(stdscr, self.service)

            if isinstance(key, set):  # orders changed in the database
                if self.active_tab == 3 and items:
                    keep_order_id = items[self.cursor].id
                if "new_order" in key:
                    self._set_status("New order received!")
            elif key in ("q", "Q"):
                break
            elif key in ("1", "2", "3", "4"):
                self.active_tab = int(key) - 1
                self.cursor = 0
            elif key == "r":
                self._set_status("Refreshed!")
            elif key in ("\t", "l", curses.KEY_RIGHT):
                self.active_tab = (self.active_tab + 1) % len(TABS)
                self.cursor = 0
            elif key in ("h", curses.KEY_LEFT):
                self.active_tab = (self.active_tab - 1) % len(TABS)
                self.cursor = 0
            elif key in ("j", curses.KEY_DOWN) and items:
                self.cursor = min(len(items) - 1, self.cursor + 1)
            elif key in ("k", curses.KEY_UP) and items:
                self.cursor = max(0, self.cursor - 1)
            elif key == "g":
                self.cursor = 0
            elif key == "G" and items:
                self.cursor = len(items) - 1
            elif key in ("t", " ", "b") and items and self.active_tab == 3:
                self._handle_move_order(items[self.cursor], -1 if key == "b" else 1)
                keep_order_id = items[self.cursor].id
            elif key == "a" and self.active_tab in (0, 1, 2):
                self._handle_add(stdscr)
            elif key == "e" and items and self.active_tab in (0, 1, 2):
                self._handle_edit(stdscr, items[self.cursor])
            elif key in ("t", " ") and items and self.active_tab in (1, 2):
                self._handle_toggle(items[self.cursor])
            elif key in ("\n", "\r", curses.KEY_ENTER) and items:
                if self.active_tab == 2:
                    msg, is_err = manage_set_items(stdscr, self.service, items[self.cursor])
                    self._set_status(msg, is_err)
                elif self.active_tab == 3:
                    show_order_details_modal(stdscr, self.service, items[self.cursor])
                else:
                    self._handle_edit(stdscr, items[self.cursor])
            elif key == "i" and items and self.active_tab == 2:
                msg, is_err = manage_set_items(stdscr, self.service, items[self.cursor])
                self._set_status(msg, is_err)
            elif key == "d" and items and self.active_tab in (0, 1, 2):
                self._handle_delete(stdscr, items[self.cursor])

    def _get_current_items(self) -> list:
        if self.active_tab == 0:
            return self.service.list_categories()
        if self.active_tab == 1:
            return self.service.list_products()
        if self.active_tab == 2:
            return self.service.list_sets()
        return self.service.list_orders()

    def _set_status(self, msg: str, is_error: bool = False) -> None:
        self.status_msg = msg
        self.status_is_error = is_error

    def _handle_add(self, stdscr: curses.window) -> None:
        try:
            if self.active_tab == 0:
                name = prompt_input(stdscr, "New category name")
                if name is None:
                    return
                cat = self.service.create_category(name)
                self._set_status(f"Category added: {cat.name}")
                return

            is_set = self.active_tab == 2
            label = "Set" if is_set else "Product"
            cat_id = self._pick_category(stdscr)
            if cat_id == -1:
                return
            name = prompt_input(stdscr, f"{label} name")
            if name is None:
                return
            price_str = prompt_input(stdscr, f"{label} price")
            if price_str is None:
                return
            price = parse_decimal(price_str)
            created = self.service.create_product(name, price, cat_id, is_set=is_set)
            self._set_status(f"{label} added: {created.name}")

            if is_set and confirm_dialog(stdscr, f"Add items to '{created.name}' now?"):
                msg, is_err = manage_set_items(stdscr, self.service, created)
                self._set_status(msg, is_err)
        except Exception as exc:
            self._set_status(f"Error: {exc}", is_error=True)

    def _handle_edit(self, stdscr: curses.window, item: object) -> None:
        try:
            if isinstance(item, Category):
                name = prompt_input(stdscr, "Category name", default=item.name)
                if name is None:
                    return
                self.service.update_category(item.id, name)
                self._set_status(f"Category updated: {name}")
            elif isinstance(item, Product):
                cat_id = self._pick_category(stdscr, current_id=item.category_id)
                if cat_id == -1:
                    return
                name = prompt_input(stdscr, "Name", default=item.name)
                if name is None:
                    return
                price_str = prompt_input(stdscr, "Price", default=str(int(item.price)))
                if price_str is None:
                    return
                price = parse_decimal(price_str)
                self.service.update_product(item.id, name, price, cat_id)
                self._set_status(f"Updated: {name}")
        except Exception as exc:
            self._set_status(f"Error: {exc}", is_error=True)

    def _handle_toggle(self, item: Product) -> None:
        try:
            updated = self.service.toggle_availability(item.id)
            if updated:
                state = "Available" if updated.is_available else "Unavailable"
                self._set_status(f"'{updated.name}' is now {state}")
        except Exception as exc:
            self._set_status(f"Error: {exc}", is_error=True)

    def _handle_move_order(self, order: OrderSummary, step: int) -> None:
        try:
            status = self.service.move_order(order.id, order.status, step)
            self._set_status(f"Order #{order.order_number}: {status.capitalize()}")
        except Exception as exc:
            self._set_status(f"Error: {exc}", is_error=True)

    def _handle_delete(self, stdscr: curses.window, item: object) -> None:
        try:
            name = getattr(item, "name", str(item))
            if not confirm_dialog(stdscr, f"Delete '{name}'?"):
                return
            archived = False
            if isinstance(item, Category):
                self.service.delete_category(item.id)
            elif isinstance(item, Product):
                archived = self.service.delete_product(item.id)
            if archived:
                self._set_status(f"Archived (sales history kept): {name}")
            else:
                self._set_status(f"Deleted: {name}")
        except Exception as exc:
            self._set_status(f"Error: {exc}", is_error=True)

    def _pick_category(
        self,
        stdscr: curses.window,
        current_id: Optional[int] = None,
    ) -> Optional[int]:
        categories = self.service.list_categories()
        options: list[tuple[Optional[int], str]] = [(None, "(Uncategorized)")]
        options.extend((c.id, c.name) for c in categories)
        selected = select_option(stdscr, "Select Category", options, current_val=current_id)
        if selected is CANCELLED:
            return -1
        return selected  # type: ignore[return-value]
