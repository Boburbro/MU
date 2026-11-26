from app.modules.jobs.entity import Category
from app.modules.jobs.repository import CategoryRepository

DEFAULT_CATEGORIES = [
    "IT & Dev",
    "Design",
    "Marketing",
    "Sales",
    "Finance",
    "Education",
    "Customer Support",
    "Logistics",
]


async def seed_categories(repo: CategoryRepository) -> None:
    if await repo.list():
        return
    for name in DEFAULT_CATEGORIES:
        await repo.add(Category(name=name))
