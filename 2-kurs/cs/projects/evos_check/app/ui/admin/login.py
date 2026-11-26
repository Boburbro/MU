import curses

from app.services.admin_service import AdminService
from app.ui.admin.modals import prompt_input
from app.ui.screen import ensure_size


def login_screen(stdscr: curses.window, service: AdminService) -> bool:
    """Render login prompts and authenticate admin user."""
    error = ""
    while True:
        ensure_size(stdscr)
        stdscr.clear()
        h, w = stdscr.getmaxyx()
        title = " EVOS ADMIN PANEL - LOGIN "
        info = "Press Esc to exit"
        stdscr.addstr(max(1, h // 2 - 5), max(0, (w - len(title)) // 2), title, curses.A_BOLD)
        stdscr.addstr(max(2, h // 2 - 4), max(0, (w - len(info)) // 2), info, curses.A_DIM)
        if error:
            stdscr.addstr(
                max(3, h // 2 - 3),
                max(0, (w - len(error)) // 2),
                error,
                curses.color_pair(3) if curses.has_colors() else curses.A_BOLD,
            )
        stdscr.refresh()

        username = prompt_input(stdscr, "Username", default="")
        if username is None:
            return False
        password = prompt_input(stdscr, "Password", default="", mask=True)
        if password is None:
            return False

        if service.authenticate(username, password):
            return True
        error = "Invalid username or password!"
