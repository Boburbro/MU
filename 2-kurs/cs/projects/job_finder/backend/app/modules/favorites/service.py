from app.core.enums import JobStatus
from app.core.exceptions import NotFoundError
from app.modules.favorites.repository import FavoriteRepository
from app.modules.jobs.entity import Job
from app.modules.jobs.repository import JobRepository


class FavoriteService:
    def __init__(self, favorites: FavoriteRepository, jobs: JobRepository) -> None:
        self._favorites = favorites
        self._jobs = jobs

    async def add(self, user_id: int, job_id: int) -> None:
        job = await self._jobs.get(job_id)
        if job is None or job.status != JobStatus.OPEN:
            raise NotFoundError("Vakansiya topilmadi")
        await self._favorites.add(user_id, job_id)

    async def remove(self, user_id: int, job_id: int) -> None:
        await self._favorites.remove(user_id, job_id)

    async def list(self, user_id: int, offset: int = 0, limit: int = 20) -> list[Job]:
        ids = await self._favorites.list_job_ids(user_id, offset, limit)
        return await self._jobs.get_many(ids)
