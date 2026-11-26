import curses
import locale

from app.domain.entities import PREPARING, READY, Order
from app.services.order_service import OrderService
from app.ui.events import wait_for_event
from app.ui.screen import ensure_size

CELL_WIDTH = 8


class BoardTUI:
    """Read-only screen for the hall: which orders are being prepared and which are ready."""

    def __init__(self, service: OrderService) -> None:
        self.service = service

    def run(self) -> None:
        locale.setlocale(locale.LC_ALL, "")
        curses.wrapper(self._main)

    def _main(self, stdscr: curses.window) -> None:
        curses.curs_set(0)
        stdscr.keypad(True)
        if curses.has_colors():
            curses.start_color()
            curses.use_default_colors()
            curses.init_pair(2, curses.COLOR_GREEN, -1)
            curses.init_pair(4, curses.COLOR_YELLOW, -1)

        # Subscribe before the first read so no change can slip in between.
        self.service.watch_orders()
        while True:
            self._draw(stdscr, self.service.get_today_queue())
            if wait_for_event(stdscr, self.service) in ("q", "Q"):
                break

    def _draw(self, stdscr: curses.window, orders: list[Order]) -> None:
        ensure_size(stdscr)
        stdscr.erase()
        h, w = stdscr.getmaxyx()
        title = "EVOS ORDER BOARD"
        stdscr.addstr(0, (w - len(title)) // 2, title, curses.A_BOLD)
        stdscr.hline(1, 0, curses.ACS_HLINE, w)

        middle = w // 2
        stdscr.vline(2, middle, curses.ACS_VLINE, h - 3)
        columns = [
            ("PREPARING", PREPARING, 0, middle, curses.color_pair(4)),
            ("READY", READY, middle + 1, w - middle - 1, curses.color_pair(2)),
        ]
        for label, status, x, width, color in columns:
            numbers = [o.order_number for o in orders if o.status == status]
            self._draw_column(stdscr, label, numbers, x, width, color | curses.A_BOLD)

        stdscr.addstr(h - 1, 1, "q: Quit", curses.A_DIM)
        stdscr.refresh()

    def _draw_column(
        self,
        stdscr: curses.window,
        label: str,
        numbers: list[int],
        x: int,
        width: int,
        attr: int,
    ) -> None:
        h, _ = stdscr.getmaxyx()
        stdscr.addstr(3, x + (width - len(label)) // 2, label, attr | curses.A_REVERSE)

        per_row = max(1, (width - 2) // CELL_WIDTH)
        rows = (h - 8) // 2  # numbers sit on every second line
        capacity = per_row * rows
        hidden = max(0, len(numbers) - capacity)
        # Longest-waiting orders are shown first.
        for i, number in enumerate(numbers[:capacity]):
            row, col = divmod(i, per_row)
            stdscr.addstr(5 + row * 2, x + 2 + col * CELL_WIDTH, f"#{number}", attr)
        if hidden:
            stdscr.addstr(h - 2, x + 2, f"+{hidden} more", curses.A_DIM)
