import os
from decimal import Decimal
from typing import Optional

from app.domain.entities import (
    ORDER_STATUSES,
    Category,
    OrderDetail,
    OrderSummary,
    Product,
    SetItem,
)
from app.repositories.category_repo import CategoryRepository
from app.repositories.order_repo import OrderRepository
from app.repositories.product_repo import ProductRepository


class AdminService:
    """Business logic for admin panel (auth, categories, products, sets, orders)."""

    def __init__(
        self,
        category_repo: CategoryRepository,
        product_repo: ProductRepository,
        order_repo: Optional[OrderRepository] = None,
    ) -> None:
        self.category_repo = category_repo
        self.product_repo = product_repo
        self.order_repo = order_repo

    @staticmethod
    def authenticate(username: str, password: str) -> bool:
        expected_user = os.getenv("ADMIN_USER", "admin")
        expected_pass = os.getenv("ADMIN_PASSWORD", "admin")
        return username == expected_user and password == expected_pass

    # Categories
    def list_categories(self) -> list[Category]:
        return self.category_repo.get_all()

    def create_category(self, name: str) -> Category:
        clean = name.strip()
        if not clean:
            raise ValueError("Category name cannot be empty")
        return self.category_repo.create(clean)

    def update_category(self, category_id: int, name: str) -> Optional[Category]:
        clean = name.strip()
        if not clean:
            raise ValueError("Category name cannot be empty")
        return self.category_repo.update(category_id, clean)

    def delete_category(self, category_id: int) -> None:
        self.category_repo.delete(category_id)

    # Products & Sets
    def list_products(self) -> list[Product]:
        return self.product_repo.get_all(only_available=False, is_set=False)

    def list_sets(self) -> list[Product]:
        return self.product_repo.get_all(only_available=False, is_set=True)

    def create_product(
        self,
        name: str,
        price: Decimal | float,
        category_id: Optional[int],
        is_set: bool = False,
    ) -> Product:
        clean = name.strip()
        if not clean:
            raise ValueError("Name cannot be empty")
        if Decimal(str(price)) < 0:
            raise ValueError("Price cannot be negative")
        return self.product_repo.create(
            name=clean,
            price=price,
            category_id=category_id,
            is_set=is_set,
        )

    def update_product(
        self,
        product_id: int,
        name: str,
        price: Decimal | float,
        category_id: Optional[int],
    ) -> Optional[Product]:
        clean = name.strip()
        if not clean:
            raise ValueError("Name cannot be empty")
        if Decimal(str(price)) < 0:
            raise ValueError("Price cannot be negative")
        return self.product_repo.update(product_id, clean, price, category_id)

    def toggle_availability(self, product_id: int) -> Optional[Product]:
        return self.product_repo.toggle_availability(product_id)

    def delete_product(self, product_id: int) -> bool:
        """Delete a product or set. Returns True if it was archived instead."""
        with self.product_repo.transaction():
            self.product_repo.lock(product_id)
            set_names = self.product_repo.get_set_names_containing(product_id)
            if set_names:
                raise ValueError(f"Remove it from these sets first: {', '.join(set_names)}")
            if self.product_repo.has_orders(product_id):
                self.product_repo.archive(product_id)
                return True
            self.product_repo.delete(product_id)
            return False

    # Set items
    def get_set_items(self, set_product_id: int) -> list[SetItem]:
        return self.product_repo.get_set_items(set_product_id)

    def add_set_item(
        self,
        set_product_id: int,
        item_product_id: int,
        quantity: int,
    ) -> SetItem:
        if quantity <= 0:
            raise ValueError("Quantity must be greater than 0")
        return self.product_repo.add_or_update_set_item(
            set_product_id, item_product_id, quantity
        )

    def remove_set_item(self, set_item_id: int) -> None:
        self.product_repo.remove_set_item(set_item_id)

    # Orders
    def watch_orders(self) -> None:
        if self.order_repo is not None:
            self.order_repo.listen_for_changes()

    def take_order_events(self) -> set[str]:
        return self.order_repo.take_events() if self.order_repo is not None else set()

    def order_events_fileno(self) -> int:
        assert self.order_repo is not None
        return self.order_repo.events_fileno()

    def move_order(self, order_id: int, current: str, step: int) -> str:
        """Move an order one step forward (+1) or back (-1) and return the new status."""
        if self.order_repo is None:
            raise ValueError("Orders are not available")
        target = ORDER_STATUSES.index(current) + step
        if step not in (1, -1) or not 0 <= target < len(ORDER_STATUSES):
            raise ValueError(f"Order is already {current}")
        new = ORDER_STATUSES[target]
        if not self.order_repo.update_status(order_id, current, new):
            raise ValueError("Order was changed elsewhere, try again")
        return new

    def list_orders(self) -> list[OrderSummary]:
        if self.order_repo is None:
            return []
        return self.order_repo.get_all_orders_summary()

    def get_order_details(self, order_id: int) -> list[OrderDetail]:
        if self.order_repo is None:
            return []
        return self.order_repo.get_order_details(order_id)
