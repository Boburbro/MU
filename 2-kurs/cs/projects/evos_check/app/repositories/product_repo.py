from decimal import Decimal
from typing import ContextManager, Optional

from app.core.database import Database
from app.domain.entities import Product, SetItem


class ProductRepository:
    """Data access layer for products and combo sets."""

    def __init__(self, db: Database) -> None:
        self.db = db

    def get_all(
        self,
        only_available: bool = True,
        is_set: Optional[bool] = None,
    ) -> list[Product]:
        conditions: list[str] = ["p.is_archived = FALSE"]
        params: list[object] = []

        if only_available:
            conditions.append("p.is_available = TRUE")
            # A set with nothing in it cannot be sold.
            conditions.append(
                "(p.is_set = FALSE OR EXISTS "
                "(SELECT 1 FROM set_items si WHERE si.set_product_id = p.id))"
            )
        if is_set is not None:
            conditions.append("p.is_set = %s")
            params.append(is_set)

        where_clause = f"WHERE {' AND '.join(conditions)}"
        rows = self.db.fetch_all(
            f"""
            SELECT
                p.id,
                p.name,
                p.price,
                p.is_available,
                p.category_id,
                c.name AS category_name,
                p.is_set
            FROM products p
            LEFT JOIN categories c ON c.id = p.category_id
            {where_clause}
            ORDER BY p.id;
            """,
            tuple(params) if params else None,
        )
        return [Product(**row) for row in rows]

    def get_by_id(self, product_id: int) -> Optional[Product]:
        row = self.db.fetch_one(
            """
            SELECT
                p.id,
                p.name,
                p.price,
                p.is_available,
                p.category_id,
                c.name AS category_name,
                p.is_set
            FROM products p
            LEFT JOIN categories c ON c.id = p.category_id
            WHERE p.id = %s;
            """,
            (product_id,),
        )
        return Product(**row) if row else None

    def create(
        self,
        name: str,
        price: Decimal | float,
        category_id: Optional[int] = None,
        is_set: bool = False,
        is_available: bool = True,
    ) -> Product:
        row = self.db.fetch_one(
            """
            INSERT INTO products (name, price, category_id, is_set, is_available)
            VALUES (%s, %s, %s, %s, %s)
            RETURNING id;
            """,
            (name, price, category_id, is_set, is_available),
        )
        assert row is not None
        created = self.get_by_id(row["id"])
        assert created is not None
        return created

    def update(
        self,
        product_id: int,
        name: str,
        price: Decimal | float,
        category_id: Optional[int],
    ) -> Optional[Product]:
        self.db.execute(
            """
            UPDATE products
            SET name = %s, price = %s, category_id = %s
            WHERE id = %s;
            """,
            (name, price, category_id, product_id),
        )
        return self.get_by_id(product_id)

    def toggle_availability(self, product_id: int) -> Optional[Product]:
        self.db.execute(
            """
            UPDATE products
            SET is_available = NOT is_available
            WHERE id = %s AND is_archived = FALSE;
            """,
            (product_id,),
        )
        return self.get_by_id(product_id)

    def transaction(self) -> ContextManager[None]:
        return self.db.transaction()

    def lock(self, product_id: int) -> None:
        """Block new sales of this product until the current transaction ends."""
        self.db.execute(
            "SELECT id FROM products WHERE id = %s FOR UPDATE;",
            (product_id,),
        )

    def has_orders(self, product_id: int) -> bool:
        row = self.db.fetch_one(
            "SELECT 1 AS found FROM order_items WHERE product_id = %s LIMIT 1;",
            (product_id,),
        )
        return row is not None

    def get_set_names_containing(self, product_id: int) -> list[str]:
        rows = self.db.fetch_all(
            """
            SELECT p.name
            FROM set_items si
            JOIN products p ON p.id = si.set_product_id
            WHERE si.item_product_id = %s AND p.is_archived = FALSE
            ORDER BY p.id;
            """,
            (product_id,),
        )
        return [row["name"] for row in rows]

    def archive(self, product_id: int) -> None:
        self.db.execute(
            "UPDATE products SET is_archived = TRUE, is_available = FALSE WHERE id = %s;",
            (product_id,),
        )

    def delete(self, product_id: int) -> None:
        self.db.execute(
            "DELETE FROM products WHERE id = %s;",
            (product_id,),
        )

    # ------------------------------------------------------------------
    # Combo set items
    # ------------------------------------------------------------------

    def get_set_items(self, set_product_id: int) -> list[SetItem]:
        rows = self.db.fetch_all(
            """
            SELECT
                si.id,
                si.set_product_id,
                si.item_product_id,
                si.quantity,
                p.name AS item_name,
                p.price AS item_price
            FROM set_items si
            JOIN products p ON p.id = si.item_product_id
            WHERE si.set_product_id = %s
            ORDER BY si.id;
            """,
            (set_product_id,),
        )
        return [SetItem(**row) for row in rows]

    def add_or_update_set_item(
        self,
        set_product_id: int,
        item_product_id: int,
        quantity: int,
    ) -> SetItem:
        row = self.db.fetch_one(
            """
            INSERT INTO set_items (set_product_id, item_product_id, quantity)
            VALUES (%s, %s, %s)
            ON CONFLICT (set_product_id, item_product_id)
            DO UPDATE SET quantity = EXCLUDED.quantity
            RETURNING id, set_product_id, item_product_id, quantity;
            """,
            (set_product_id, item_product_id, quantity),
        )
        assert row is not None
        return SetItem(**row)

    def remove_set_item(self, set_item_id: int) -> None:
        self.db.execute(
            "DELETE FROM set_items WHERE id = %s;",
            (set_item_id,),
        )
