import curses
from decimal import Decimal, InvalidOperation
from typing import Optional

from app.ui.screen import ensure_size

CANCELLED = object()


def prompt_input(
    stdscr: curses.window,
    label: str,
    default: str = "",
    mask: bool = False,
) -> Optional[str]:
    """Show a centered input modal and return entered text or None if cancelled."""
    buf = list(default)
    curses.curs_set(1)
    try:
        while True:
            ensure_size(stdscr)
            h, w = stdscr.getmaxyx()
            box_w = min(54, max(30, w - 4))
            box_h = 5
            y0 = max(0, (h - box_h) // 2)
            x0 = max(0, (w - box_w) // 2)

            win = curses.newwin(box_h, box_w, y0, x0)
            win.keypad(True)
            win.box()
            win.addstr(0, 2, f" {label} "[: box_w - 4], curses.A_BOLD)

            display = ("*" * len(buf)) if mask else "".join(buf)
            max_in = box_w - 4
            shown = display[-max_in:]
            win.addstr(2, 2, shown.ljust(max_in))
            win.move(2, 2 + len(shown))
            win.refresh()

            ch = win.get_wch()
            if ch in ("\n", "\r", curses.KEY_ENTER):
                return "".join(buf)
            if ch == "\x1b":
                return None
            if ch in (curses.KEY_BACKSPACE, "\b", "\x7f"):
                if buf:
                    buf.pop()
            elif isinstance(ch, str) and ch.isprintable():
                buf.append(ch)
    finally:
        curses.curs_set(0)


def select_option(
    stdscr: curses.window,
    title: str,
    options: list[tuple[object, str]],
    current_val: object = None,
) -> object:
    """Show a scrollable selection modal and return selected value or CANCELLED."""
    idx = 0
    for i, (val, _) in enumerate(options):
        if val == current_val:
            idx = i
            break

    while True:
        ensure_size(stdscr)
        h, w = stdscr.getmaxyx()
        box_w = min(60, max(34, w - 4))
        box_h = min(len(options) + 4, max(8, h - 4))
        y0 = max(0, (h - box_h) // 2)
        x0 = max(0, (w - box_w) // 2)

        win = curses.newwin(box_h, box_w, y0, x0)
        win.keypad(True)
        win.box()
        win.addstr(0, 2, f" {title} "[: box_w - 4], curses.A_BOLD)

        max_vis = box_h - 3
        start = max(0, idx - max_vis + 1)
        for i, (_, text) in enumerate(options[start : start + max_vis]):
            real_i = start + i
            attr = curses.color_pair(1) | curses.A_BOLD if real_i == idx else curses.A_NORMAL
            win.addstr(1 + i, 2, text[: box_w - 4].ljust(box_w - 4), attr)

        win.addstr(box_h - 1, 2, " j/k:Select  Enter:OK  Esc:Cancel "[: box_w - 4], curses.A_DIM)
        win.refresh()

        ch = win.get_wch()
        if ch in ("\n", "\r", curses.KEY_ENTER):
            return options[idx][0]
        if ch in ("\x1b", "q"):
            return CANCELLED
        if ch in ("j", curses.KEY_DOWN):
            idx = min(len(options) - 1, idx + 1)
        elif ch in ("k", curses.KEY_UP):
            idx = max(0, idx - 1)


def confirm_dialog(stdscr: curses.window, message: str) -> bool:
    """Show a yes/no confirmation modal."""
    ensure_size(stdscr)
    h, w = stdscr.getmaxyx()
    box_w = min(max(len(message) + 6, 36), w - 4)
    box_h = 5
    y0 = max(0, (h - box_h) // 2)
    x0 = max(0, (w - box_w) // 2)

    win = curses.newwin(box_h, box_w, y0, x0)
    win.keypad(True)
    win.box()
    win.addstr(1, 2, message[: box_w - 4])
    win.addstr(3, 2, "[y / Enter] Yes    [n / Esc] No", curses.A_BOLD)
    win.refresh()

    while True:
        ch = win.get_wch()
        if ch in ("y", "Y", "\n", "\r", curses.KEY_ENTER):
            return True
        if ch in ("n", "N", "\x1b", "q"):
            return False


def parse_decimal(raw: str) -> Decimal:
    """Parse a numeric string into Decimal."""
    try:
        return Decimal(raw.replace(",", ".").strip())
    except InvalidOperation as exc:
        raise ValueError("Invalid price format") from exc
