from app.core import Database
from app.repositories import CategoryRepository, OrderRepository, ProductRepository
from app.services import OrderService
from app.ui import BoardTUI


def main() -> None:
    with Database() as db:
        order_service = OrderService(
            ProductRepository(db), OrderRepository(db), CategoryRepository(db)
        )
        BoardTUI(order_service).run()


if __name__ == "__main__":
    main()
