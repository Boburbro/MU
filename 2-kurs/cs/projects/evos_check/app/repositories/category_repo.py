from typing import Optional

from app.core.database import Database
from app.domain.entities import Category


class CategoryRepository:
    """Data access layer for product categories."""

    def __init__(self, db: Database) -> None:
        self.db = db

    def get_all(self) -> list[Category]:
        rows = self.db.fetch_all(
            "SELECT id, name, created_at FROM categories ORDER BY id;"
        )
        return [Category(**row) for row in rows]

    def get_by_id(self, category_id: int) -> Optional[Category]:
        row = self.db.fetch_one(
            "SELECT id, name, created_at FROM categories WHERE id = %s;",
            (category_id,),
        )
        return Category(**row) if row else None

    def create(self, name: str) -> Category:
        row = self.db.fetch_one(
            """
            INSERT INTO categories (name)
            VALUES (%s)
            RETURNING id, name, created_at;
            """,
            (name,),
        )
        assert row is not None
        return Category(**row)

    def update(self, category_id: int, name: str) -> Optional[Category]:
        row = self.db.fetch_one(
            """
            UPDATE categories
            SET name = %s
            WHERE id = %s
            RETURNING id, name, created_at;
            """,
            (name, category_id),
        )
        return Category(**row) if row else None

    def delete(self, category_id: int) -> None:
        self.db.execute(
            "DELETE FROM categories WHERE id = %s;",
            (category_id,),
        )
