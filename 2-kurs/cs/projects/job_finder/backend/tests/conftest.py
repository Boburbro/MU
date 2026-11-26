import pytest

from app.core.enums import Role
from app.modules.applications.service import ApplicationService
from app.modules.auth.service import AuthService
from app.modules.companies.service import CompanyService
from app.modules.favorites.service import FavoriteService
from app.modules.jobs.service import JobService
from app.modules.users.service import UserService
from tests.fakes import (
    FakeApplicationRepository,
    FakeCategoryRepository,
    FakeCompanyRepository,
    FakeFavoriteRepository,
    FakeJobRepository,
    FakeUserRepository,
)


class World:
    """Barcha fake repository va servislar bitta joyda."""

    def __init__(self) -> None:
        self.users = FakeUserRepository()
        self.companies = FakeCompanyRepository()
        self.categories = FakeCategoryRepository()
        self.jobs = FakeJobRepository()
        self.apps = FakeApplicationRepository(self.jobs)
        self.favorites = FakeFavoriteRepository()

        self.auth = AuthService(self.users)
        self.user_service = UserService(self.users)
        self.company_service = CompanyService(self.companies)
        self.job_service = JobService(self.jobs, self.companies, self.categories)
        self.app_service = ApplicationService(self.apps, self.jobs, self.companies)
        self.favorite_service = FavoriteService(self.favorites, self.jobs)

    async def employer_with_company(self, username="boss"):
        user, _ = await self.auth.register(username, "secret1", Role.EMPLOYER)
        company = await self.company_service.upsert(
            user.id, name="Acme", description="", city="Tashkent", website=""
        )
        return user, company

    async def candidate(self, username="ali"):
        user, _ = await self.auth.register(username, "secret1", Role.CANDIDATE)
        return user

    async def open_job(self, owner_id, title="Python dev"):
        return await self.job_service.create(
            owner_id, title=title, description="Backend developer kerak"
        )


@pytest.fixture
def world() -> World:
    return World()
