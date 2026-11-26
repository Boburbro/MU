from decimal import Decimal
from typing import ContextManager, Optional

from app.core.database import Database
from app.domain.entities import Order, OrderDetail, OrderItem, OrderSummary


NEW_ORDER_CHANNEL = "new_order"
ORDER_STATUS_CHANNEL = "order_status"


class OrderRepository:
    """Data access layer for orders and order items."""

    def __init__(self, db: Database) -> None:
        self.db = db

    def transaction(self) -> ContextManager[None]:
        return self.db.transaction()

    def listen_for_changes(self) -> None:
        self.db.listen(NEW_ORDER_CHANNEL)
        self.db.listen(ORDER_STATUS_CHANNEL)

    def take_events(self) -> set[str]:
        return self.db.take_notifications()

    def events_fileno(self) -> int:
        return self.db.fileno()

    def create_order(self) -> Order:
        row = self.db.fetch_one(
            "INSERT INTO orders DEFAULT VALUES RETURNING id, order_number, order_date, created_at, status;",
        )
        assert row is not None
        return Order(**row)

    def add_item(
        self,
        order_id: int,
        product_id: int,
        quantity: int,
        unit_price: Decimal | float,
    ) -> OrderItem:
        row = self.db.fetch_one(
            """
            INSERT INTO order_items (order_id, product_id, quantity, unit_price)
            VALUES (%s, %s, %s, %s)
            RETURNING id, order_id, product_id, quantity, unit_price, subtotal;
            """,
            (order_id, product_id, quantity, unit_price),
        )
        assert row is not None
        return OrderItem(**row)

    def get_order_details(self, order_id: int) -> list[OrderDetail]:
        rows = self.db.fetch_all(
            """
            SELECT
                o.order_number,
                o.order_date,
                p.name AS product_name,
                oi.quantity,
                oi.unit_price,
                oi.subtotal
            FROM order_items oi
            JOIN orders o ON o.id = oi.order_id
            JOIN products p ON p.id = oi.product_id
            WHERE o.id = %s
            ORDER BY oi.id;
            """,
            (order_id,),
        )
        return [OrderDetail(**row) for row in rows]

    def get_daily_queue(self) -> list[Order]:
        rows = self.db.fetch_all(
            """
            SELECT id, order_number, order_date, created_at, status
            FROM orders
            WHERE order_date = CURRENT_DATE
            ORDER BY order_number ASC;
            """
        )
        return [Order(**row) for row in rows]

    def get_order_total(self, order_id: int) -> Optional[Decimal]:
        row = self.db.fetch_one(
            """
            SELECT COALESCE(SUM(oi.subtotal), 0) AS total_price
            FROM orders o
            LEFT JOIN order_items oi ON oi.order_id = o.id
            WHERE o.id = %s
            GROUP BY o.id;
            """,
            (order_id,),
        )
        return row["total_price"] if row else None

    def update_status(self, order_id: int, current: str, new: str) -> bool:
        """Change the status only if it is still `current`. Returns False otherwise."""
        row = self.db.fetch_one(
            "UPDATE orders SET status = %s WHERE id = %s AND status = %s RETURNING id;",
            (new, order_id, current),
        )
        return row is not None

    def get_all_orders_summary(self) -> list[OrderSummary]:
        rows = self.db.fetch_all(
            """
            SELECT
                o.id,
                o.order_number,
                o.order_date,
                o.created_at,
                o.status,
                COUNT(oi.id) AS items_count,
                COALESCE(SUM(oi.subtotal), 0) AS total_price
            FROM orders o
            LEFT JOIN order_items oi ON oi.order_id = o.id
            GROUP BY o.id, o.order_number, o.order_date, o.created_at, o.status
            ORDER BY o.order_date DESC, o.order_number DESC;
            """
        )
        return [OrderSummary(**row) for row in rows]
