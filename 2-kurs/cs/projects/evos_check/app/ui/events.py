import curses
import select
import sys
from typing import Protocol

# How often to let curses notice a terminal resize. This never queries the database.
RESIZE_CHECK_SECONDS = 0.2


class OrderEventSource(Protocol):
    def take_order_events(self) -> set[str]: ...

    def order_events_fileno(self) -> int: ...


def wait_for_event(stdscr: curses.window, source: OrderEventSource) -> object:
    """Block until a key is pressed or the database announces an order change.

    Returns the key, or a set of notification channel names.
    """
    while True:
        # Reads only what the server has already pushed; sends nothing.
        channels = source.take_order_events()
        if channels:
            return channels

        stdscr.nodelay(True)
        try:
            return stdscr.get_wch()
        except curses.error:
            pass  # no key waiting
        finally:
            stdscr.nodelay(False)

        # Wakes immediately on a key press or on data from PostgreSQL.
        select.select([sys.stdin, source.order_events_fileno()], [], [], RESIZE_CHECK_SECONDS)
