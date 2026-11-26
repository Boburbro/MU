from dataclasses import dataclass
from datetime import date, datetime
from decimal import Decimal
from typing import Optional

PREPARING = "preparing"
READY = "ready"
DELIVERED = "delivered"
ORDER_STATUSES = (PREPARING, READY, DELIVERED)  # in lifecycle order


@dataclass
class Category:
    id: int
    name: str
    created_at: Optional[datetime] = None


@dataclass
class Product:
    id: int
    name: str
    price: Decimal
    is_available: bool = True
    category_id: Optional[int] = None
    category_name: Optional[str] = None
    is_set: bool = False


@dataclass
class SetItem:
    id: int
    set_product_id: int
    item_product_id: int
    quantity: int
    item_name: Optional[str] = None
    item_price: Optional[Decimal] = None


@dataclass
class Order:
    id: int
    order_number: int
    order_date: date
    created_at: Optional[datetime] = None
    status: str = PREPARING


@dataclass
class OrderItem:
    id: int
    order_id: int
    product_id: int
    quantity: int
    unit_price: Decimal
    subtotal: Optional[Decimal] = None


@dataclass
class OrderDetail:
    order_number: int
    order_date: date
    product_name: str
    quantity: int
    unit_price: Decimal
    subtotal: Decimal


@dataclass
class OrderSummary:
    id: int
    order_number: int
    order_date: date
    created_at: Optional[datetime]
    items_count: int
    total_price: Decimal
    status: str = PREPARING
