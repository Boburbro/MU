import os
from contextlib import contextmanager
from pathlib import Path
from typing import Any, Iterator, Optional
from urllib.parse import quote_plus

import psycopg2
from dotenv import load_dotenv
from psycopg2.extras import RealDictCursor
from yoyo import get_backend, read_migrations

load_dotenv()

MIGRATIONS_DIR = Path(__file__).resolve().parents[2] / "migrations"


class Database:
    """PostgreSQL connection and low-level query runner."""

    def __init__(
        self,
        host: Optional[str] = None,
        port: Optional[int] = None,
        dbname: Optional[str] = None,
        user: Optional[str] = None,
        password: Optional[str] = None,
        auto_init: bool = True,
    ) -> None:
        self.host = host or os.getenv("DB_HOST", "localhost")
        self.port = int(port or os.getenv("DB_PORT", 5432))
        self.dbname = dbname or os.getenv("DB_NAME", "evos_check")
        self.user = user or os.getenv("DB_USER", "postgres")
        self.password = password if password is not None else os.getenv("DB_PASSWORD", "")
        self.conn: Optional[psycopg2.extensions.connection] = None
        if auto_init:
            self.init_tables()

    def connect(self) -> psycopg2.extensions.connection:
        """Open a PostgreSQL connection if one is not already open."""
        if self.conn is None or self.conn.closed:
            self.conn = psycopg2.connect(
                host=self.host,
                port=self.port,
                dbname=self.dbname,
                user=self.user,
                password=self.password,
            )
            # Each query commits on its own; use transaction() to group several.
            self.conn.autocommit = True
        return self.conn

    @contextmanager
    def transaction(self) -> Iterator[None]:
        """Run all queries in the block atomically: commit on success, else roll back."""
        with self.connect():
            yield

    def listen(self, channel: str) -> None:
        """Subscribe to a PostgreSQL notification channel (a trusted constant)."""
        self.execute(f"LISTEN {channel};")

    def take_notifications(self) -> set[str]:
        """Return the channels notified since the last call. Never blocks."""
        conn = self.connect()
        conn.poll()
        channels = {notify.channel for notify in conn.notifies}
        conn.notifies.clear()
        return channels

    def fileno(self) -> int:
        """Socket of the connection, for use with select()."""
        return self.connect().fileno()

    def close(self) -> None:
        """Close the active database connection."""
        if self.conn is not None and not self.conn.closed:
            self.conn.close()
            self.conn = None

    def __enter__(self) -> "Database":
        self.connect()
        return self

    def __exit__(self, exc_type: Any, exc_val: Any, exc_tb: Any) -> None:
        self.close()

    def _dsn(self) -> str:
        user = quote_plus(self.user)
        password = quote_plus(self.password)
        return f"postgresql://{user}:{password}@{self.host}:{self.port}/{self.dbname}"

    def init_tables(self) -> None:
        """Apply pending yoyo SQL migrations from the migrations/ directory."""
        backend = get_backend(self._dsn())
        try:
            migrations = read_migrations(str(MIGRATIONS_DIR))
            to_apply = backend.to_apply(migrations)
            if to_apply:
                backend.apply_migrations(to_apply)
                backend.connection.commit()
        finally:
            backend.connection.close()

    def execute(
        self,
        query: str,
        params: Optional[tuple[Any, ...] | dict[str, Any]] = None,
    ) -> None:
        """Execute an INSERT, UPDATE, DELETE, or DDL query."""
        with self.connect().cursor() as cur:
            cur.execute(query, params)

    def fetch_one(
        self,
        query: str,
        params: Optional[tuple[Any, ...] | dict[str, Any]] = None,
    ) -> Optional[dict[str, Any]]:
        """Execute a query and return a single row as a dict, or None."""
        with self.connect().cursor(cursor_factory=RealDictCursor) as cur:
            cur.execute(query, params)
            row = cur.fetchone()
        return dict(row) if row is not None else None

    def fetch_all(
        self,
        query: str,
        params: Optional[tuple[Any, ...] | dict[str, Any]] = None,
    ) -> list[dict[str, Any]]:
        """Execute a query and return all rows as a list of dicts."""
        conn = self.connect()
        with conn.cursor(cursor_factory=RealDictCursor) as cur:
            cur.execute(query, params)
            return [dict(row) for row in cur.fetchall()]
