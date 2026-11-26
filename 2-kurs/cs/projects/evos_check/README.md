# EVOS Check

A terminal-based ordering system for a fast food restaurant. It has three parts: a **kiosk** for customers, an **admin panel** for staff and an **order board** for the hall. The interface is built with `curses`, and data is stored in PostgreSQL.

## Features

**Kiosk**
- Browse the menu by category or by sets (combos)
- Add items to the cart and change quantities
- Place an order and get a receipt with a queue number (numbering restarts at 1 every day)
- View today's order queue with each order's status

**Admin panel**
- Sign in with a username and password
- Manage categories, products and sets
- Temporarily mark a product or set as unavailable
- View orders and their details; new orders appear instantly (PostgreSQL `LISTEN`/`NOTIFY`)
- Move orders through Preparing → Ready → Delivered

**Order board**
- Shows today's orders in two columns, **Preparing** and **Ready**
- Updates instantly; delivered orders disappear

## Requirements

- Python 3.10 or newer
- PostgreSQL 12 or newer
- A terminal of at least 60×20
- The `curses` module (included with Python on Linux and macOS)

## Installation

Run the commands from the project folder.

1. Create a virtual environment and install the dependencies:

   ```bash
   python3 -m venv venv
   source venv/bin/activate      # fish: source venv/bin/activate.fish
   pip install -r requirements.txt
   ```

2. Create an empty PostgreSQL database:

   ```bash
   createdb -h localhost -U postgres evos_check
   ```

3. Create the settings file:

   ```bash
   cp .env.example .env
   ```

   Set the values in `.env` to match your setup:

   | Variable | Purpose |
   |---|---|
   | `DB_HOST`, `DB_PORT` | PostgreSQL server address and port |
   | `DB_NAME` | Database name |
   | `DB_USER`, `DB_PASSWORD` | Database user and password |
   | `ADMIN_USER`, `ADMIN_PASSWORD` | Admin panel sign-in details |

   Be sure to set `ADMIN_USER` and `ADMIN_PASSWORD`. If they are missing, the app accepts `admin` / `admin`.

   Do not commit the `.env` file to git.

You do not need to create tables by hand: when the app starts, it automatically applies any new migrations from the `migrations/` folder.

## Running

Admin panel:

```bash
python admin.py
```

Kiosk:

```bash
python main.py
```

Order board:

```bash
python board.py
```

The menu is empty in a new database. Add categories and products in the admin panel first, then open the kiosk.

## Tests

The unit tests use the standard `unittest` module and do not need a database. With the virtual environment active, run:

```bash
python -m unittest -v
```

## Key bindings

Use `j`/`k` or `↑`/`↓` to move through lists.

### Kiosk

| Key | Action |
|---|---|
| `h`/`l`, `←`/`→`, `Tab` | Switch category (`Tab`, `l` and `→` move forward) |
| `g` / `G` | Jump to the top / bottom of the list |
| `Enter`, `a` | Enter a quantity and add to the cart |
| `+` / `-` | Increase / decrease the quantity by one |
| `c` | Open the cart |
| `o` | Place the order |
| `u` | Show today's queue |
| `q` | Quit |

**In the cart:** `+`/`-` changes the quantity, `e` lets you type a quantity, `d` removes the item, `x` clears the cart, `o` or `Enter` places the order, and `q` or `Esc` goes back.

### Admin panel

| Key | Action |
|---|---|
| `1`–`4` | Open the Categories, Products, Sets or Orders tab |
| `h`/`l`, `←`/`→`, `Tab` | Switch tab (`Tab`, `l` and `→` move forward) |
| `g` / `G` | Jump to the top / bottom of the list |
| `a` | Add |
| `e` | Edit (`Enter` also works for categories and products) |
| `t`, `Space` | Toggle availability (products and sets) |
| `i`, `Enter` | Open the contents of a set (Sets tab) |
| `Enter` | Show order details (Orders tab) |
| `t`, `Space` | Move an order to the next status (Orders tab) |
| `b` | Move an order back one status (Orders tab) |
| `d` | Delete (not on the Orders tab) |
| `r` | Refresh |
| `q` | Quit |

**Inside a set:** `a` adds a product, `e` changes its quantity, `d` removes it, and `q` or `Esc` goes back.

In input dialogs (kiosk and admin panel), `Enter` confirms and `Esc` cancels.

### Order board

`q` quits.

## Business rules

- A new order starts as **Preparing**. It can move one step at a time: Preparing → Ready → Delivered, or back to fix a mistake.
- An order and all of its items are saved in a single transaction. If anything fails, nothing is saved.
- One order can contain at most 100 units of each product (`MAX_QUANTITY` in `app/services/order_service.py`).
- Deleting a product or set that has been sold archives it: it disappears from the lists, and the order history is kept. One that has never been sold is deleted permanently.
- A product that belongs to a set must be removed from that set before it can be deleted.
- Empty sets do not appear in the kiosk menu.
- The minimum terminal size is defined in `app/ui/screen.py`.

## Project structure

```text
.
├── main.py              # kiosk
├── admin.py             # admin panel
├── board.py             # order status board
├── migrations/          # SQL migrations (yoyo)
├── tests/               # unit tests
└── app/
    ├── core/            # database connection and transactions
    ├── domain/          # data models (dataclasses)
    ├── repositories/    # SQL queries
    ├── services/        # business logic
    └── ui/              # curses interface (admin, user, board)
```

Request flow: `ui → services → repositories → core`.

## Tech stack

Python, `curses`, PostgreSQL, `psycopg2`, `yoyo-migrations`, `python-dotenv`.
