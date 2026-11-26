"""UI logic that works without a terminal."""

import unittest
from decimal import Decimal
from unittest.mock import MagicMock

from app.domain.entities import Product
from app.ui.admin.modals import parse_decimal
from app.ui.user.app import UserTUI


class ParseDecimalTests(unittest.TestCase):
    def test_accepts_comma_dot_and_spaces(self) -> None:
        for raw in ("12.5", "12,5", " 12.5 "):
            with self.subTest(raw=raw):
                self.assertEqual(parse_decimal(raw), Decimal("12.5"))

    def test_rejects_text(self) -> None:
        for raw in ("", "abc", "12.5.1"):
            with self.subTest(raw=raw):
                with self.assertRaisesRegex(ValueError, "Invalid price"):
                    parse_decimal(raw)


class KioskTests(unittest.TestCase):
    def setUp(self) -> None:
        self.osh = Product(1, "Osh", Decimal("25000"), category_id=10)
        self.combo = Product(2, "Combo", Decimal("30000"), is_set=True)
        service = MagicMock()
        service.list_menu.return_value = [self.osh, self.combo]
        self.tui = UserTUI(service)

    def test_cart_quantity_goes_up_and_down(self) -> None:
        self.tui._adjust_cart(self.osh, +1)
        self.tui._adjust_cart(self.osh, +1)
        self.assertEqual(self.tui.cart[1][1], 2)
        self.tui._adjust_cart(self.osh, -1)
        self.assertEqual(self.tui.cart[1][1], 1)

    def test_item_leaves_cart_at_zero(self) -> None:
        self.tui._adjust_cart(self.osh, +1)
        self.tui._adjust_cart(self.osh, -1)
        self.assertNotIn(1, self.tui.cart)

    def test_menu_filters(self) -> None:
        self.assertEqual(self.tui._filtered_menu("ALL"), [self.osh, self.combo])
        self.assertEqual(self.tui._filtered_menu("SETS"), [self.combo])
        self.assertEqual(self.tui._filtered_menu(10), [self.osh])


if __name__ == "__main__":
    unittest.main()
