from app.core.enums import JobStatus, Role
from app.core.exceptions import ConflictError, ForbiddenError, NotFoundError
from app.modules.applications.repository import ApplicationRepository
from app.modules.jobs.entity import Category, Job, JobFilter
from app.modules.jobs.repository import CategoryRepository, JobRepository
from app.modules.users.entity import User
from app.modules.users.repository import UserRepository


class AdminService:
    def __init__(
        self,
        users: UserRepository,
        jobs: JobRepository,
        apps: ApplicationRepository,
        categories: CategoryRepository,
    ) -> None:
        self._users = users
        self._jobs = jobs
        self._apps = apps
        self._categories = categories

    async def stats(self) -> dict[str, int]:
        return {
            "candidates": await self._users.count(Role.CANDIDATE),
            "employers": await self._users.count(Role.EMPLOYER),
            "jobs": await self._jobs.count(JobFilter(status=None)),
            "open_jobs": await self._jobs.count(JobFilter(status=JobStatus.OPEN)),
            "applications": await self._apps.count(),
        }

    async def list_users(
        self, offset: int = 0, limit: int = 20, search: str | None = None
    ) -> list[User]:
        return await self._users.list(offset=offset, limit=limit, search=search)

    async def set_user_active(self, user_id: int, is_active: bool) -> User:
        user = await self._users.get_by_id(user_id)
        if user is None:
            raise NotFoundError("Foydalanuvchi topilmadi")
        if user.role == Role.ADMIN:
            raise ForbiddenError("Adminni bloklab bo'lmaydi")
        await self._users.set_active(user_id, is_active)
        user.is_active = is_active
        return user

    async def list_jobs(self, flt: JobFilter) -> tuple[list[Job], int]:
        return await self._jobs.search(flt), await self._jobs.count(flt)

    async def set_job_status(self, job_id: int, status: JobStatus) -> Job:
        job = await self._jobs.get(job_id)
        if job is None:
            raise NotFoundError("Vakansiya topilmadi")
        job.status = status
        return await self._jobs.update(job)

    async def delete_job(self, job_id: int) -> None:
        if await self._jobs.get(job_id) is None:
            raise NotFoundError("Vakansiya topilmadi")
        await self._jobs.delete(job_id)

    async def add_category(self, name: str) -> Category:
        name = name.strip()
        if await self._categories.get_by_name(name):
            raise ConflictError("Bunday kategoriya mavjud")
        return await self._categories.add(Category(name=name))

    async def delete_category(self, category_id: int) -> None:
        if await self._categories.get(category_id) is None:
            raise NotFoundError("Kategoriya topilmadi")
        await self._categories.delete(category_id)
