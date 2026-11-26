import curses

from app.domain.entities import PREPARING, READY, Category, OrderSummary, Product
from app.services.admin_service import AdminService
from app.ui.screen import ensure_size

TABS = ["[1] Categories", "[2] Products", "[3] Sets", "[4] Orders"]


def draw_main(
    stdscr: curses.window,
    service: AdminService,
    active_tab: int,
    cursor: int,
    items: list,
    status_msg: str,
    status_is_error: bool,
) -> None:
    """Render the main tabbed admin screen."""
    ensure_size(stdscr)
    stdscr.clear()
    h, w = stdscr.getmaxyx()

    header = " EVOS ADMIN "
    stdscr.addstr(0, 0, header, curses.color_pair(4) | curses.A_BOLD)
    col = len(header) + 2
    for idx, tab in enumerate(TABS):
        if col + len(tab) + 2 >= w:
            break
        attr = curses.color_pair(1) | curses.A_BOLD if idx == active_tab else curses.A_NORMAL
        stdscr.addstr(0, col, f" {tab} ", attr)
        col += len(tab) + 3

    stdscr.hline(1, 0, curses.ACS_HLINE, w)

    if active_tab == 0:
        cols_header = f"{'ID':<5} {'Category Name':<40}"
    elif active_tab == 1:
        cols_header = f"{'ID':<5} {'Name':<35} {'Category':<14} {'Price':>10}  {'Status':<11}"
    elif active_tab == 2:
        cols_header = f"{'ID':<5} {'Set Name':<24} {'Category':<12} {'Price':>10}  {'Items':<26} {'Status':<11}"
    else:
        cols_header = f"{'ID':<4} {'Queue':<6} {'Status':<11} {'Date':<10} {'Time':<8} {'Rows':>4} {'Total':>9}"

    stdscr.addstr(2, 1, cols_header[: max(0, w - 2)], curses.A_BOLD | curses.A_UNDERLINE)

    max_rows = max(1, h - 6)
    start = max(0, cursor - max_rows + 1)
    visible = items[start : start + max_rows]

    if not items:
        stdscr.addstr(4, 2, "(No data. Press 'a' to add)", curses.A_DIM)
    else:
        for i, item in enumerate(visible):
            real_idx = start + i
            y = 3 + i
            line = format_row(service, item)
            attr = curses.color_pair(1) | curses.A_BOLD if real_idx == cursor else row_color(item)
            stdscr.addstr(y, 1, line[: max(0, w - 2)].ljust(max(0, w - 2)), attr)

    if h >= 4:
        status_attr = curses.color_pair(3) if status_is_error else curses.color_pair(2)
        stdscr.addstr(h - 2, 1, status_msg[: max(0, w - 2)], status_attr)
        if active_tab == 0:
            keys_help = " j/k:Move  1-4/Tab:Section  a:Add  Enter/e:Edit  d:Delete  r:Refresh  q:Quit "
        elif active_tab == 1:
            keys_help = " j/k:Move  1-4/Tab:Section  a:Add  Enter/e:Edit  t/Space:Toggle  d:Delete  q:Quit "
        elif active_tab == 2:
            keys_help = " j/k:Move  1-4/Tab:Section  a:Add  Enter/i:Items  e:Edit  t:Toggle  d:Delete  q:Quit "
        else:
            keys_help = " t/Space:Next  b:Back  Enter:Details  j/k:Move  q:Quit "
        stdscr.addstr(h - 1, 0, keys_help[: max(0, w - 1)].ljust(max(0, w - 1)), curses.color_pair(5))

    stdscr.refresh()


def row_color(item: object) -> int:
    if isinstance(item, OrderSummary):
        if item.status == PREPARING:
            return curses.color_pair(4)
        if item.status == READY:
            return curses.color_pair(2) | curses.A_BOLD
        return curses.A_DIM
    return curses.A_NORMAL


def _fit(text: str, width: int) -> str:
    if len(text) > width:
        return text[: max(0, width - 3)] + "..."
    return text


def format_row(service: AdminService, item: object) -> str:
    """Format a Category or Product entity into a table row string."""
    if isinstance(item, Category):
        return f"{item.id:<5} {_fit(item.name, 40):<40}"
    if isinstance(item, Product):
        cat = item.category_name or "-"
        status = "Available" if item.is_available else "Unavailable"
        if not item.is_set:
            return f"{item.id:<5} {_fit(item.name, 35):<35} {_fit(cat, 14):<14} {item.price:>10,.0f}  {status:<11}"
        set_items = service.get_set_items(item.id)
        summary = ", ".join(f"{si.item_name} x{si.quantity}" for si in set_items) or "(empty)"
        return (
            f"{item.id:<5} {_fit(item.name, 24):<24} {_fit(cat, 12):<12} "
            f"{item.price:>10,.0f}  {_fit(summary, 26):<26} {status:<11}"
        )
    if isinstance(item, OrderSummary):
        t_str = item.created_at.strftime("%H:%M:%S") if item.created_at else "-"
        number = f"#{item.order_number}"
        return (
            f"{item.id:<4} {number:<6} {item.status.capitalize():<11} {str(item.order_date):<10} "
            f"{t_str:<8} {item.items_count:>4} {item.total_price:>9,.0f}"
        )
    return str(item)


def show_order_details_modal(
    stdscr: curses.window,
    service: AdminService,
    order: OrderSummary,
) -> None:
    """Display line items for the selected order."""
    details = service.get_order_details(order.id)
    ensure_size(stdscr)
    stdscr.clear()
    h, w = stdscr.getmaxyx()
    t_str = order.created_at.strftime("%H:%M:%S") if order.created_at else "-"
    title = f" ORDER #{order.order_number} | {order.order_date} {t_str} "
    stdscr.addstr(0, 0, title[:w], curses.color_pair(4) | curses.A_BOLD)
    stdscr.hline(1, 0, curses.ACS_HLINE, w)
    stdscr.addstr(
        2,
        1,
        f"{'Product':<34} {'Qty':>5} {'Unit':>10} {'Subtotal':>12}"[: max(0, w - 2)],
        curses.A_BOLD | curses.A_UNDERLINE,
    )

    if not details:
        stdscr.addstr(4, 2, "(No items in this order)", curses.A_DIM)
    else:
        max_rows = max(1, h - 6)
        for i, d in enumerate(details[:max_rows]):
            line = f"{_fit(d.product_name, 34):<34} {d.quantity:>5} {d.unit_price:>10,.0f} {d.subtotal:>12,.0f}"
            stdscr.addstr(3 + i, 1, line[: max(0, w - 2)])

    if h >= 3:
        stdscr.addstr(
            h - 2,
            1,
            f"Total: {order.total_price:,.0f} so'm"[: max(0, w - 2)],
            curses.color_pair(2) | curses.A_BOLD,
        )
        help_line = " Press any key to go back "
        stdscr.addstr(h - 1, 0, help_line[: max(0, w - 1)].ljust(max(0, w - 1)), curses.color_pair(5))

    stdscr.refresh()
    stdscr.get_wch()
