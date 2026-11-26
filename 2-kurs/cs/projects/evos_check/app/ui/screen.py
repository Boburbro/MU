import curses

MIN_HEIGHT = 20
MIN_WIDTH = 60


def ensure_size(stdscr: curses.window) -> None:
    """Block until the terminal is big enough to draw on; q or Esc quits."""
    while True:
        h, w = stdscr.getmaxyx()
        if h >= MIN_HEIGHT and w >= MIN_WIDTH:
            return
        stdscr.clear()
        lines = [
            "Terminal too small",
            f"Need {MIN_WIDTH}x{MIN_HEIGHT}, now {w}x{h}",
            "Resize or press q",
        ]
        for y, line in enumerate(lines[:h]):
            # insnstr never moves the cursor past the last cell, so it cannot fail there.
            stdscr.insnstr(y, 0, line, w)
        stdscr.refresh()
        if stdscr.get_wch() in ("q", "Q", "\x1b"):
            raise SystemExit(0)
