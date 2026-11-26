from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.enums import ApplicationStatus
from app.modules.applications.entity import Application
from app.modules.applications.model import ApplicationModel
from app.modules.applications.repository import ApplicationRepository
from app.modules.jobs.model import JobModel


class SqlApplicationRepository(ApplicationRepository):
    def __init__(self, session: AsyncSession) -> None:
        self._s = session

    async def add(self, application: Application) -> Application:
        model = ApplicationModel(
            job_id=application.job_id,
            candidate_id=application.candidate_id,
            cover_letter=application.cover_letter,
            status=application.status.value,
        )
        self._s.add(model)
        await self._s.flush()
        await self._s.refresh(model)
        return model.to_entity()

    async def get(self, application_id: int) -> Application | None:
        model = await self._s.get(ApplicationModel, application_id)
        return model.to_entity() if model else None

    async def find(self, job_id: int, candidate_id: int) -> Application | None:
        stmt = select(ApplicationModel).where(
            ApplicationModel.job_id == job_id, ApplicationModel.candidate_id == candidate_id
        )
        model = (await self._s.execute(stmt)).unique().scalar_one_or_none()
        return model.to_entity() if model else None

    async def list_by_candidate(
        self, candidate_id: int, offset: int, limit: int
    ) -> list[Application]:
        stmt = (
            select(ApplicationModel)
            .where(ApplicationModel.candidate_id == candidate_id)
            .order_by(ApplicationModel.id.desc())
            .offset(offset)
            .limit(limit)
        )
        return [m.to_entity() for m in (await self._s.execute(stmt)).unique().scalars()]

    async def list_by_job(self, job_id: int, offset: int, limit: int) -> list[Application]:
        stmt = (
            select(ApplicationModel)
            .where(ApplicationModel.job_id == job_id)
            .order_by(ApplicationModel.id.desc())
            .offset(offset)
            .limit(limit)
        )
        return [m.to_entity() for m in (await self._s.execute(stmt)).unique().scalars()]

    async def set_status(self, application_id: int, status: ApplicationStatus) -> Application:
        model = await self._s.get(ApplicationModel, application_id)
        model.status = status.value
        await self._s.flush()
        await self._s.refresh(model)
        return model.to_entity()

    async def exists_for_company(self, company_id: int, candidate_id: int) -> bool:
        stmt = (
            select(func.count(ApplicationModel.id))
            .join(JobModel, JobModel.id == ApplicationModel.job_id)
            .where(JobModel.company_id == company_id, ApplicationModel.candidate_id == candidate_id)
        )
        return (await self._s.execute(stmt)).scalar_one() > 0

    async def count(self) -> int:
        return (await self._s.execute(select(func.count(ApplicationModel.id)))).scalar_one()
