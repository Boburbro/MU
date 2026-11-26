from fastapi import APIRouter, Depends, Query
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.database import get_session
from app.core.deps import get_current_user, require_employer
from app.core.enums import JobType
from app.modules.companies.router import get_company_repository
from app.modules.jobs.entity import JobFilter
from app.modules.jobs.repository import CategoryRepository, JobRepository
from app.modules.jobs.schemas import CategoryOut, JobIn, JobOut, JobPage, JobStatusIn
from app.modules.jobs.service import JobService
from app.modules.jobs.sql_repository import SqlCategoryRepository, SqlJobRepository
from app.modules.users.entity import User

public_router = APIRouter(tags=["jobs"])
employer_router = APIRouter(prefix="/employer/jobs", tags=["employer"])


def get_job_repository(session: AsyncSession = Depends(get_session)) -> JobRepository:
    return SqlJobRepository(session)


def get_category_repository(session: AsyncSession = Depends(get_session)) -> CategoryRepository:
    return SqlCategoryRepository(session)


def get_job_service(
    jobs: JobRepository = Depends(get_job_repository),
    companies=Depends(get_company_repository),
    categories: CategoryRepository = Depends(get_category_repository),
) -> JobService:
    return JobService(jobs, companies, categories)


@public_router.get("/categories", response_model=list[CategoryOut])
async def list_categories(
    _: User = Depends(get_current_user), repo: CategoryRepository = Depends(get_category_repository)
):
    return await repo.list()


@public_router.get("/jobs", response_model=JobPage)
async def search_jobs(
    q: str | None = None,
    category_id: int | None = None,
    city: str | None = None,
    job_type: JobType | None = None,
    salary_min: int | None = Query(default=None, ge=0),
    offset: int = Query(default=0, ge=0),
    limit: int = Query(default=20, ge=1, le=50),
    _: User = Depends(get_current_user),
    service: JobService = Depends(get_job_service),
):
    flt = JobFilter(
        query=q,
        category_id=category_id,
        city=city,
        job_type=job_type,
        salary_min=salary_min,
        offset=offset,
        limit=limit,
    )
    items, total = await service.search_public(flt)
    return JobPage(items=items, total=total, offset=offset, limit=limit)


@public_router.get("/jobs/{job_id}", response_model=JobOut)
async def get_job(
    job_id: int, _: User = Depends(get_current_user), service: JobService = Depends(get_job_service)
):
    return await service.get_public(job_id)


@employer_router.post("", response_model=JobOut, status_code=201)
async def create_job(
    data: JobIn,
    user: User = Depends(require_employer),
    service: JobService = Depends(get_job_service),
):
    return await service.create(user.id, **data.model_dump())


@employer_router.get("", response_model=JobPage)
async def my_jobs(
    offset: int = Query(default=0, ge=0),
    limit: int = Query(default=20, ge=1, le=50),
    user: User = Depends(require_employer),
    service: JobService = Depends(get_job_service),
):
    items, total = await service.list_mine(user.id, offset, limit)
    return JobPage(items=items, total=total, offset=offset, limit=limit)


@employer_router.put("/{job_id}", response_model=JobOut)
async def update_job(
    job_id: int,
    data: JobIn,
    user: User = Depends(require_employer),
    service: JobService = Depends(get_job_service),
):
    return await service.update(user.id, job_id, **data.model_dump())


@employer_router.patch("/{job_id}/status", response_model=JobOut)
async def set_job_status(
    job_id: int,
    data: JobStatusIn,
    user: User = Depends(require_employer),
    service: JobService = Depends(get_job_service),
):
    return await service.set_status(user.id, job_id, data.status)
