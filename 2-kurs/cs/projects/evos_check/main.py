from app.core import Database
from app.repositories import CategoryRepository, OrderRepository, ProductRepository
from app.services import OrderService
from app.ui import UserTUI


def main() -> None:
    with Database() as db:
        category_repo = CategoryRepository(db)
        product_repo = ProductRepository(db)
        order_repo = OrderRepository(db)
        order_service = OrderService(product_repo, order_repo, category_repo)
        tui = UserTUI(order_service)
        tui.run()


if __name__ == "__main__":
    main()
