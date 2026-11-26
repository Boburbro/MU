import os
import unittest
from decimal import Decimal
from unittest.mock import MagicMock, create_autospec, patch

from app.repositories import CategoryRepository, OrderRepository, ProductRepository
from app.services.admin_service import AdminService


class AdminServiceTestCase(unittest.TestCase):
    def setUp(self) -> None:
        self.category_repo = create_autospec(CategoryRepository, instance=True)
        self.product_repo = create_autospec(ProductRepository, instance=True)
        self.product_repo.transaction.return_value = MagicMock()
        self.service = AdminService(self.category_repo, self.product_repo)


class AuthenticationTests(AdminServiceTestCase):
    @patch.dict(os.environ, {"ADMIN_USER": "boss", "ADMIN_PASSWORD": "test-pass"})
    def test_only_the_configured_credentials_work(self) -> None:
        self.assertTrue(self.service.authenticate("boss", "test-pass"))
        self.assertFalse(self.service.authenticate("boss", "wrong"))
        self.assertFalse(self.service.authenticate("admin", "test-pass"))


class ValidationTests(AdminServiceTestCase):
    def test_category_name_is_trimmed(self) -> None:
        self.service.create_category("  Drinks  ")
        self.category_repo.create.assert_called_once_with("Drinks")

    def test_blank_category_name_is_rejected(self) -> None:
        with self.assertRaises(ValueError):
            self.service.create_category("   ")
        with self.assertRaises(ValueError):
            self.service.update_category(1, "")
        self.category_repo.create.assert_not_called()
        self.category_repo.update.assert_not_called()

    def test_invalid_product_is_rejected(self) -> None:
        for name, price in (("  ", Decimal("1")), ("Osh", Decimal("-1"))):
            with self.subTest(name=name, price=price):
                with self.assertRaises(ValueError):
                    self.service.create_product(name, price, None)
                with self.assertRaises(ValueError):
                    self.service.update_product(1, name, price, None)
        self.product_repo.create.assert_not_called()
        self.product_repo.update.assert_not_called()

    def test_free_product_is_allowed(self) -> None:
        self.service.create_product(" Water ", Decimal("0"), None)
        self.product_repo.create.assert_called_once_with(
            name="Water", price=Decimal("0"), category_id=None, is_set=False
        )

    def test_set_item_quantity_must_be_positive(self) -> None:
        with self.assertRaises(ValueError):
            self.service.add_set_item(1, 2, 0)
        self.product_repo.add_or_update_set_item.assert_not_called()


class DeleteProductTests(AdminServiceTestCase):
    def setUp(self) -> None:
        super().setUp()
        self.product_repo.get_set_names_containing.return_value = []
        self.product_repo.has_orders.return_value = False

    def test_unsold_product_is_deleted(self) -> None:
        self.assertFalse(self.service.delete_product(1))
        self.product_repo.delete.assert_called_once_with(1)
        self.product_repo.archive.assert_not_called()

    def test_sold_product_is_archived(self) -> None:
        self.product_repo.has_orders.return_value = True
        self.assertTrue(self.service.delete_product(1))
        self.product_repo.archive.assert_called_once_with(1)
        self.product_repo.delete.assert_not_called()

    def test_product_used_in_a_set_is_kept(self) -> None:
        self.product_repo.get_set_names_containing.return_value = ["Combo"]
        with self.assertRaisesRegex(ValueError, "Combo"):
            self.service.delete_product(1)
        self.product_repo.delete.assert_not_called()
        self.product_repo.archive.assert_not_called()


class OrderStatusTests(AdminServiceTestCase):
    def setUp(self) -> None:
        super().setUp()
        self.order_repo = create_autospec(OrderRepository, instance=True)
        self.order_repo.update_status.return_value = True
        self.service = AdminService(self.category_repo, self.product_repo, self.order_repo)

    def test_moves_one_step_in_either_direction(self) -> None:
        cases = [
            ("preparing", 1, "ready"),
            ("ready", 1, "delivered"),
            ("delivered", -1, "ready"),
            ("ready", -1, "preparing"),
        ]
        for current, step, expected in cases:
            with self.subTest(current=current, step=step):
                self.assertEqual(self.service.move_order(5, current, step), expected)
                self.order_repo.update_status.assert_called_with(5, current, expected)

    def test_cannot_move_past_the_ends_or_skip(self) -> None:
        for current, step in (("delivered", 1), ("preparing", -1), ("preparing", 2)):
            with self.subTest(current=current, step=step):
                with self.assertRaises(ValueError):
                    self.service.move_order(5, current, step)
        self.order_repo.update_status.assert_not_called()

    def test_stale_status_is_reported(self) -> None:
        self.order_repo.update_status.return_value = False
        with self.assertRaisesRegex(ValueError, "changed elsewhere"):
            self.service.move_order(5, "preparing", 1)


class OrderListingTests(AdminServiceTestCase):
    def test_orders_are_empty_without_a_repository(self) -> None:
        self.assertEqual(self.service.list_orders(), [])
        self.assertEqual(self.service.get_order_details(1), [])


if __name__ == "__main__":
    unittest.main()
