from decimal import Decimal
from typing import Optional

from app.domain.entities import Category, Order, OrderDetail, OrderItem, Product, SetItem
from app.repositories.category_repo import CategoryRepository
from app.repositories.order_repo import OrderRepository
from app.repositories.product_repo import ProductRepository


MAX_QUANTITY = 100  # per product in one order


class OrderService:
    """Business logic layer for menu, orders, and totals."""

    def __init__(
        self,
        product_repo: ProductRepository,
        order_repo: OrderRepository,
        category_repo: Optional[CategoryRepository] = None,
    ) -> None:
        self.product_repo = product_repo
        self.order_repo = order_repo
        self.category_repo = category_repo

    def list_categories(self) -> list[Category]:
        if self.category_repo is None:
            return []
        return self.category_repo.get_all()

    def list_menu(self) -> list[Product]:
        return self.product_repo.get_all(only_available=True)

    def get_set_items(self, set_product_id: int) -> list[SetItem]:
        return self.product_repo.get_set_items(set_product_id)

    def create_order_with_items(
        self,
        items: list[tuple[int, int]],
    ) -> tuple[Order, list[OrderItem]]:
        """Create an order from a list of (product_id, quantity) pairs."""
        if not items:
            raise ValueError("Cart is empty")

        for _, quantity in items:
            if quantity <= 0:
                raise ValueError("Quantity must be greater than 0")
            if quantity > MAX_QUANTITY:
                raise ValueError(f"Quantity cannot exceed {MAX_QUANTITY}")

        # The order and all its items are saved together or not at all.
        with self.order_repo.transaction():
            order = self.order_repo.create_order()
            created_items: list[OrderItem] = []

            for product_id, quantity in items:
                product = self.product_repo.get_by_id(product_id)
                if product is None:
                    raise ValueError(f"Product id={product_id} not found")
                if not product.is_available:
                    raise ValueError(f"Product '{product.name}' is currently unavailable")
                if product.is_set and not self.product_repo.get_set_items(product.id):
                    raise ValueError(f"Set '{product.name}' is empty")

                item = self.order_repo.add_item(
                    order_id=order.id,
                    product_id=product.id,
                    quantity=quantity,
                    unit_price=product.price,
                )
                created_items.append(item)

        return order, created_items

    def get_receipt(self, order_id: int) -> tuple[list[OrderDetail], Optional[Decimal]]:
        details = self.order_repo.get_order_details(order_id)
        total = self.order_repo.get_order_total(order_id)
        return details, total

    def watch_orders(self) -> None:
        self.order_repo.listen_for_changes()

    def take_order_events(self) -> set[str]:
        return self.order_repo.take_events()

    def order_events_fileno(self) -> int:
        return self.order_repo.events_fileno()

    def get_today_queue(self) -> list[Order]:
        return self.order_repo.get_daily_queue()
