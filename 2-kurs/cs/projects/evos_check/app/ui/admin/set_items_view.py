import curses

from app.domain.entities import Product
from app.services.admin_service import AdminService
from app.ui.admin.modals import CANCELLED, confirm_dialog, prompt_input, select_option
from app.ui.screen import ensure_size


def manage_set_items(
    stdscr: curses.window,
    service: AdminService,
    set_product: Product,
) -> tuple[str, bool]:
    """Interactive sub-view for managing products inside a combo set."""
    sub_cursor = 0
    status_msg = f"Managing items for '{set_product.name}'"
    status_is_error = False

    while True:
        set_items = service.get_set_items(set_product.id)
        if set_items:
            sub_cursor = max(0, min(sub_cursor, len(set_items) - 1))
        else:
            sub_cursor = 0

        ensure_size(stdscr)
        stdscr.clear()
        h, w = stdscr.getmaxyx()
        title = f" SET ITEMS: {set_product.name} ({set_product.price:,.0f}) "
        stdscr.addstr(0, 0, title[:w], curses.color_pair(4) | curses.A_BOLD)
        stdscr.hline(1, 0, curses.ACS_HLINE, w)
        stdscr.addstr(
            2,
            1,
            f"{'ID':<5} {'Product':<28} {'Qty':>6} {'Price':>12}"[: max(0, w - 2)],
            curses.A_BOLD | curses.A_UNDERLINE,
        )

        if not set_items:
            stdscr.addstr(4, 2, "(Empty. Press 'a' to add a product)", curses.A_DIM)
        else:
            max_rows = h - 6
            start = max(0, sub_cursor - max_rows + 1)
            for i, si in enumerate(set_items[start : start + max_rows]):
                attr = curses.color_pair(1) | curses.A_BOLD if start + i == sub_cursor else curses.A_NORMAL
                line = f"{si.id:<5} {str(si.item_name):<28} {si.quantity:>6} {float(si.item_price or 0):>12,.0f}"
                stdscr.addstr(3 + i, 1, line[: max(0, w - 2)].ljust(max(0, w - 2)), attr)

        if h >= 4:
            status_attr = curses.color_pair(3) if status_is_error else curses.color_pair(2)
            stdscr.addstr(h - 2, 1, status_msg[: max(0, w - 2)], status_attr)
            help_line = " j/k:Move  a:Add product  e:Edit qty  d:Remove  q/Esc:Back "
            stdscr.addstr(h - 1, 0, help_line[: max(0, w - 1)].ljust(max(0, w - 1)), curses.color_pair(5))
        stdscr.refresh()

        key = stdscr.get_wch()
        if key in ("q", "Q", "\x1b", curses.KEY_BACKSPACE, "\x7f"):
            return status_msg, status_is_error
        elif key in ("j", curses.KEY_DOWN) and set_items:
            sub_cursor = min(len(set_items) - 1, sub_cursor + 1)
        elif key in ("k", curses.KEY_UP) and set_items:
            sub_cursor = max(0, sub_cursor - 1)
        elif key == "a":
            status_msg, status_is_error = _add_item_to_set(stdscr, service, set_product)
        elif key == "e" and set_items:
            si = set_items[sub_cursor]
            qty_str = prompt_input(stdscr, f"Quantity for {si.item_name}", default=str(si.quantity))
            if qty_str is not None:
                try:
                    service.add_set_item(set_product.id, si.item_product_id, int(qty_str))
                    status_msg, status_is_error = "Quantity updated!", False
                except Exception as exc:
                    status_msg, status_is_error = f"Error: {exc}", True
        elif key == "d" and set_items:
            si = set_items[sub_cursor]
            if confirm_dialog(stdscr, f"Remove '{si.item_name}' from set?"):
                service.remove_set_item(si.id)
                status_msg, status_is_error = "Item removed from set!", False


def _add_item_to_set(
    stdscr: curses.window,
    service: AdminService,
    set_product: Product,
) -> tuple[str, bool]:
    products = service.list_products()
    if not products:
        return "Add products first in the Products tab!", True

    options = [(p.id, f"{p.name} ({p.price:,.0f})") for p in products]
    picked_id = select_option(stdscr, "Select product to add", options)
    if picked_id is CANCELLED:
        return "Cancelled", False

    qty_str = prompt_input(stdscr, "Quantity", default="1")
    if qty_str is None:
        return "Cancelled", False
    try:
        service.add_set_item(set_product.id, int(picked_id), int(qty_str))  # type: ignore[arg-type]
        return "Product added to set!", False
    except Exception as exc:
        return f"Error: {exc}", True
