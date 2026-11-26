from app.core import Database
from app.repositories import CategoryRepository, OrderRepository, ProductRepository
from app.services import AdminService
from app.ui import AdminTUI


def main() -> None:
    with Database() as db:
        category_repo = CategoryRepository(db)
        product_repo = ProductRepository(db)
        order_repo = OrderRepository(db)
        admin_service = AdminService(category_repo, product_repo, order_repo)
        tui = AdminTUI(admin_service)
        tui.run()


if __name__ == "__main__":
    main()
