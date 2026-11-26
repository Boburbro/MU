import unittest
from contextlib import contextmanager
from decimal import Decimal
from unittest.mock import create_autospec

from app.domain.entities import Product, SetItem
from app.repositories import CategoryRepository, OrderRepository, ProductRepository
from app.services.order_service import MAX_QUANTITY, OrderService


class OrderServiceTestCase(unittest.TestCase):
    def setUp(self) -> None:
        self.products = {
            1: Product(1, "Osh", Decimal("25000")),
            2: Product(2, "Choy", Decimal("3000"), is_available=False),
            3: Product(3, "Combo", Decimal("30000"), is_set=True),
        }
        self.product_repo = create_autospec(ProductRepository, instance=True)
        self.product_repo.get_by_id.side_effect = self.products.get
        self.order_repo = create_autospec(OrderRepository, instance=True)

        # Records how each transaction ended.
        self.transactions: list[str] = []

        @contextmanager
        def transaction():
            try:
                yield
            except Exception:
                self.transactions.append("rollback")
                raise
            self.transactions.append("commit")

        self.order_repo.transaction.side_effect = transaction
        self.service = OrderService(self.product_repo, self.order_repo)


class CreateOrderTests(OrderServiceTestCase):
    def test_saves_items_with_current_prices_and_commits(self) -> None:
        self.product_repo.get_set_items.return_value = [SetItem(1, 3, 1, 1)]

        order, items = self.service.create_order_with_items([(1, 2), (3, 1)])

        self.assertIs(order, self.order_repo.create_order.return_value)
        self.assertEqual(len(items), 2)
        saved = [call.kwargs for call in self.order_repo.add_item.call_args_list]
        self.assertEqual(
            [(s["product_id"], s["quantity"], s["unit_price"]) for s in saved],
            [(1, 2, Decimal("25000")), (3, 1, Decimal("30000"))],
        )
        self.assertEqual(self.transactions, ["commit"])

    def test_empty_cart_is_rejected(self) -> None:
        with self.assertRaisesRegex(ValueError, "Cart is empty"):
            self.service.create_order_with_items([])
        self.order_repo.create_order.assert_not_called()

    def test_bad_quantity_is_rejected_before_anything_is_saved(self) -> None:
        for quantity in (0, -1, MAX_QUANTITY + 1):
            with self.subTest(quantity=quantity):
                with self.assertRaises(ValueError):
                    self.service.create_order_with_items([(1, 1), (1, quantity)])
        self.order_repo.create_order.assert_not_called()

    def test_maximum_quantity_is_allowed(self) -> None:
        self.service.create_order_with_items([(1, MAX_QUANTITY)])
        self.assertEqual(self.transactions, ["commit"])

    def test_invalid_product_rolls_the_order_back(self) -> None:
        self.product_repo.get_set_items.return_value = []
        cases = {999: "not found", 2: "unavailable", 3: "is empty"}
        for product_id, message in cases.items():
            with self.subTest(product_id=product_id):
                self.transactions.clear()
                with self.assertRaisesRegex(ValueError, message):
                    self.service.create_order_with_items([(1, 1), (product_id, 1)])
                self.assertEqual(self.transactions, ["rollback"])

    def test_database_error_rolls_the_order_back(self) -> None:
        self.order_repo.add_item.side_effect = RuntimeError("db down")
        with self.assertRaises(RuntimeError):
            self.service.create_order_with_items([(1, 1)])
        self.assertEqual(self.transactions, ["rollback"])


class ReadTests(OrderServiceTestCase):
    def test_menu_asks_for_available_products_only(self) -> None:
        self.service.list_menu()
        self.product_repo.get_all.assert_called_once_with(only_available=True)

    def test_receipt_returns_details_and_total(self) -> None:
        self.order_repo.get_order_details.return_value = ["line"]
        self.order_repo.get_order_total.return_value = Decimal("5")
        self.assertEqual(self.service.get_receipt(7), (["line"], Decimal("5")))

    def test_categories_are_empty_without_a_repository(self) -> None:
        self.assertEqual(self.service.list_categories(), [])

    def test_categories_come_from_the_repository(self) -> None:
        repo = create_autospec(CategoryRepository, instance=True)
        service = OrderService(self.product_repo, self.order_repo, repo)
        self.assertIs(service.list_categories(), repo.get_all.return_value)


if __name__ == "__main__":
    unittest.main()
