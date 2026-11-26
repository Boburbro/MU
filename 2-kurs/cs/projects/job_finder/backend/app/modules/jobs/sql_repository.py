from sqlalchemy import delete, func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.modules.jobs.entity import Category, Job, JobFilter
from app.modules.jobs.model import CategoryModel, JobModel
from app.modules.jobs.repository import CategoryRepository, JobRepository


def _apply_filter(stmt, flt: JobFilter):
    if flt.status:
        stmt = stmt.where(JobModel.status == flt.status.value)
    if flt.company_id:
        stmt = stmt.where(JobModel.company_id == flt.company_id)
    if flt.category_id:
        stmt = stmt.where(JobModel.category_id == flt.category_id)
    if flt.job_type:
        stmt = stmt.where(JobModel.job_type == flt.job_type.value)
    if flt.city:
        stmt = stmt.where(JobModel.city.ilike(f"%{flt.city}%"))
    if flt.salary_min:
        stmt = stmt.where(JobModel.salary_max >= flt.salary_min)
    if flt.query:
        like = f"%{flt.query}%"
        stmt = stmt.where(JobModel.title.ilike(like) | JobModel.description.ilike(like))
    return stmt


class SqlJobRepository(JobRepository):
    def __init__(self, session: AsyncSession) -> None:
        self._s = session

    async def add(self, job: Job) -> Job:
        model = JobModel()
        model.apply_entity(job)
        self._s.add(model)
        await self._s.flush()
        await self._s.refresh(model)
        return model.to_entity()

    async def get(self, job_id: int) -> Job | None:
        model = await self._s.get(JobModel, job_id)
        return model.to_entity() if model else None

    async def update(self, job: Job) -> Job:
        model = await self._s.get(JobModel, job.id)
        model.apply_entity(job)
        await self._s.flush()
        await self._s.refresh(model)
        return model.to_entity()

    async def delete(self, job_id: int) -> None:
        await self._s.execute(delete(JobModel).where(JobModel.id == job_id))

    async def search(self, flt: JobFilter) -> list[Job]:
        stmt = _apply_filter(select(JobModel), flt)
        stmt = stmt.order_by(JobModel.id.desc()).offset(flt.offset).limit(flt.limit)
        result = await self._s.execute(stmt)
        return [m.to_entity() for m in result.unique().scalars()]

    async def count(self, flt: JobFilter) -> int:
        stmt = _apply_filter(select(func.count(JobModel.id)), flt)
        return (await self._s.execute(stmt)).scalar_one()

    async def get_many(self, job_ids: list[int]) -> list[Job]:
        if not job_ids:
            return []
        result = await self._s.execute(select(JobModel).where(JobModel.id.in_(job_ids)))
        by_id = {m.id: m.to_entity() for m in result.unique().scalars()}
        return [by_id[i] for i in job_ids if i in by_id]


class SqlCategoryRepository(CategoryRepository):
    def __init__(self, session: AsyncSession) -> None:
        self._s = session

    async def list(self) -> list[Category]:
        result = await self._s.execute(select(CategoryModel).order_by(CategoryModel.name))
        return [m.to_entity() for m in result.scalars()]

    async def get(self, category_id: int) -> Category | None:
        model = await self._s.get(CategoryModel, category_id)
        return model.to_entity() if model else None

    async def get_by_name(self, name: str) -> Category | None:
        result = await self._s.execute(select(CategoryModel).where(CategoryModel.name == name))
        model = result.scalar_one_or_none()
        return model.to_entity() if model else None

    async def add(self, category: Category) -> Category:
        model = CategoryModel(name=category.name)
        self._s.add(model)
        await self._s.flush()
        return model.to_entity()

    async def delete(self, category_id: int) -> None:
        await self._s.execute(delete(CategoryModel).where(CategoryModel.id == category_id))
