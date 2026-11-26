import curses
from decimal import Decimal

from app.domain.entities import Order, OrderDetail, Product
from app.services.order_service import OrderService
from app.ui.screen import ensure_size


def _fit(text: str, width: int) -> str:
    if len(text) > width:
        return text[: max(0, width - 3)] + "..."
    return text


def draw_kiosk(
    stdscr: curses.window,
    service: OrderService,
    filters: list[tuple[object, str]],
    active_filter: int,
    menu_items: list[Product],
    cursor: int,
    cart: dict[int, tuple[Product, int]],
    status_msg: str,
    status_is_error: bool,
) -> None:
    """Render the customer menu screen with category filter and cart summary."""
    ensure_size(stdscr)
    stdscr.clear()
    h, w = stdscr.getmaxyx()

    # Top bar: Title + Category filters
    header = " EVOS KIOSK "
    stdscr.addstr(0, 0, header, curses.color_pair(4) | curses.A_BOLD)
    col = len(header) + 1
    for idx, (_, label) in enumerate(filters):
        chip = f" {label} "
        if col + len(chip) + 1 >= w:
            break
        attr = curses.color_pair(1) | curses.A_BOLD if idx == active_filter else curses.A_NORMAL
        stdscr.addstr(0, col, chip, attr)
        col += len(chip) + 1

    stdscr.hline(1, 0, curses.ACS_HLINE, w)

    # Table header
    cols_header = f"{'Name':<38} {'Category':<12} {'Price':>10}  {'Cart':>6}"
    stdscr.addstr(2, 1, cols_header[: max(0, w - 2)], curses.A_BOLD | curses.A_UNDERLINE)

    # Menu rows (leave bottom 4 rows for cart bar, status, and keys help)
    max_rows = max(1, h - 7)
    start = max(0, cursor - max_rows + 1)
    visible = menu_items[start : start + max_rows]

    if not menu_items:
        stdscr.addstr(4, 2, "(No available items in this category)", curses.A_DIM)
    else:
        for i, item in enumerate(visible):
            real_idx = start + i
            y = 3 + i
            name = f"[SET] {item.name}" if item.is_set else item.name
            cat = item.category_name or "-"
            qty = cart[item.id][1] if item.id in cart else 0
            qty_str = f"x{qty}" if qty > 0 else "-"
            line = f"{_fit(name, 38):<38} {_fit(cat, 12):<12} {item.price:>10,.0f}  {qty_str:>6}"
            attr = curses.color_pair(1) | curses.A_BOLD if real_idx == cursor else curses.A_NORMAL
            stdscr.addstr(y, 1, line[: max(0, w - 2)].ljust(max(0, w - 2)), attr)

    if h >= 6:
        # Cart summary bar
        total_qty = sum(q for _, q in cart.values())
        total_sum = sum((p.price * q for p, q in cart.values()), Decimal("0"))
        cart_bar = f" Cart: {total_qty} item(s) | Total: {total_sum:,.0f} so'm "
        stdscr.hline(h - 4, 0, curses.ACS_HLINE, w)
        stdscr.addstr(h - 3, 1, cart_bar[: max(0, w - 2)], curses.color_pair(4) | curses.A_BOLD)

        status_attr = curses.color_pair(3) if status_is_error else curses.color_pair(2)
        stdscr.addstr(h - 2, 1, status_msg[: max(0, w - 2)], status_attr)

        help_line = " j/k:Move  h/l:Category  Enter/a:Add  +/-:Qty  c:Cart  o:Order  u:Queue  q:Quit "
        stdscr.addstr(h - 1, 0, help_line[: max(0, w - 1)].ljust(max(0, w - 1)), curses.color_pair(5))

    stdscr.refresh()


BIG_DIGITS: dict[str, list[str]] = {
    "#": [
        "  █ █  ",
        " █████ ",
        "  █ █  ",
        " █████ ",
        "  █ █  ",
    ],
    "0": [
        " █████ ",
        "██   ██",
        "██   ██",
        "██   ██",
        " █████ ",
    ],
    "1": [
        "   ██  ",
        "  ███  ",
        "   ██  ",
        "   ██  ",
        " ██████",
    ],
    "2": [
        " █████ ",
        "██   ██",
        "   ███ ",
        " ██    ",
        "███████",
    ],
    "3": [
        " █████ ",
        "     ██",
        "  ████ ",
        "     ██",
        " █████ ",
    ],
    "4": [
        "██   ██",
        "██   ██",
        "███████",
        "     ██",
        "     ██",
    ],
    "5": [
        "███████",
        "██     ",
        "██████ ",
        "     ██",
        "██████ ",
    ],
    "6": [
        " █████ ",
        "██     ",
        "██████ ",
        "██   ██",
        " █████ ",
    ],
    "7": [
        "███████",
        "    ██ ",
        "   ██  ",
        "  ██   ",
        "  ██   ",
    ],
    "8": [
        " █████ ",
        "██   ██",
        " █████ ",
        "██   ██",
        " █████ ",
    ],
    "9": [
        " █████ ",
        "██   ██",
        " ██████",
        "     ██",
        " █████ ",
    ],
}


def _big_queue_lines(order_number: int) -> list[str]:
    text = f"#{order_number}"
    rows = [""] * 5
    for ch in text:
        glyph = BIG_DIGITS.get(ch, BIG_DIGITS["0"])
        for i in range(5):
            rows[i] += glyph[i] + "  "
    return [r.rstrip() for r in rows]


def show_receipt_screen(
    stdscr: curses.window,
    order: Order,
    details: list[OrderDetail],
    total: Decimal,
) -> None:
    """Display the order receipt and big queue number until the user presses a key."""
    ensure_size(stdscr)
    stdscr.clear()
    h, w = stdscr.getmaxyx()

    big_num = _big_queue_lines(order.order_number)
    lines: list[tuple[str, int]] = [
        ("========================================", curses.A_NORMAL),
        ("           ORDER CONFIRMED!             ", curses.A_BOLD),
        ("             QUEUE NUMBER:              ", curses.A_BOLD),
    ]
    for row in big_num:
        lines.append((row, curses.color_pair(2) | curses.A_BOLD))
    lines.extend([
        (f"           Date: {order.order_date}             ", curses.A_NORMAL),
        ("========================================", curses.A_NORMAL),
    ])
    # 14 fixed lines plus a top margin; keep the total visible on short screens.
    room = h - 15
    shown = details if len(details) <= room else details[: room - 1]
    for d in shown:
        item_line = f" {_fit(d.product_name, 22):<22} x{d.quantity:<2} {d.subtotal:>10,.0f}"
        lines.append((item_line, curses.A_NORMAL))
    if len(shown) < len(details):
        lines.append((f" ... and {len(details) - len(shown)} more item(s)", curses.A_DIM))
    lines.append(("----------------------------------------", curses.A_NORMAL))
    lines.append((f" TOTAL: {total:>29,.0f} so'm", curses.A_BOLD))
    lines.append(("========================================", curses.A_NORMAL))
    lines.append(("   Press any key to continue...         ", curses.A_DIM))

    start_y = max(1, (h - len(lines)) // 2)
    for i, (text, attr) in enumerate(lines):
        if start_y + i >= h:
            break
        x = max(0, (w - len(text)) // 2)
        stdscr.addstr(start_y + i, x, text[: max(0, w - x)], attr)

    stdscr.refresh()
    stdscr.get_wch()


def show_queue_screen(stdscr: curses.window, orders: list[Order]) -> None:
    """Display today's order queue."""
    ensure_size(stdscr)
    stdscr.clear()
    h, w = stdscr.getmaxyx()
    stdscr.addstr(0, 0, " TODAY'S ORDER QUEUE ", curses.color_pair(4) | curses.A_BOLD)
    stdscr.hline(1, 0, curses.ACS_HLINE, w)
    stdscr.addstr(2, 1, f"{'Queue #':<10} {'Date':<14} {'Time':<12} {'Status':<10}", curses.A_BOLD | curses.A_UNDERLINE)

    if not orders:
        stdscr.addstr(4, 2, "(No orders today yet)", curses.A_DIM)
    else:
        max_rows = max(1, h - 5)
        for i, o in enumerate(orders[-max_rows:]):
            t_str = o.created_at.strftime("%H:%M:%S") if o.created_at else "-"
            stdscr.addstr(3 + i, 1, f"#{o.order_number:<9} {str(o.order_date):<14} {t_str:<12} {o.status.capitalize():<10}"[: max(0, w - 2)])

    if h >= 2:
        help_line = " Press any key to go back "
        stdscr.addstr(h - 1, 0, help_line[: max(0, w - 1)].ljust(max(0, w - 1)), curses.color_pair(5))
    stdscr.refresh()
    stdscr.get_wch()
