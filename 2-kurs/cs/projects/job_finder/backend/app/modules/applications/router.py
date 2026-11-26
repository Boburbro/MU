from fastapi import APIRouter, Depends, Query
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.database import get_session
from app.core.deps import require_candidate, require_employer
from app.modules.applications.repository import ApplicationRepository
from app.modules.applications.schemas import ApplicationOut, ApplicationStatusIn, ApplyIn
from app.modules.applications.service import ApplicationService
from app.modules.applications.sql_repository import SqlApplicationRepository
from app.modules.companies.router import get_company_repository
from app.modules.jobs.router import get_job_repository
from app.modules.users.entity import User

candidate_router = APIRouter(prefix="/candidate/applications", tags=["candidate"])
employer_router = APIRouter(prefix="/employer", tags=["employer"])


def get_application_repository(
    session: AsyncSession = Depends(get_session),
) -> ApplicationRepository:
    return SqlApplicationRepository(session)


def get_application_service(
    apps: ApplicationRepository = Depends(get_application_repository),
    jobs=Depends(get_job_repository),
    companies=Depends(get_company_repository),
) -> ApplicationService:
    return ApplicationService(apps, jobs, companies)


@candidate_router.post("", response_model=ApplicationOut, status_code=201)
async def apply(
    data: ApplyIn,
    user: User = Depends(require_candidate),
    service: ApplicationService = Depends(get_application_service),
):
    return await service.apply(user.id, data.job_id, data.cover_letter)


@candidate_router.get("", response_model=list[ApplicationOut])
async def my_applications(
    offset: int = Query(default=0, ge=0),
    limit: int = Query(default=20, ge=1, le=50),
    user: User = Depends(require_candidate),
    service: ApplicationService = Depends(get_application_service),
):
    return await service.list_mine(user.id, offset, limit)


@employer_router.get("/jobs/{job_id}/applications", response_model=list[ApplicationOut])
async def job_applications(
    job_id: int,
    offset: int = Query(default=0, ge=0),
    limit: int = Query(default=50, ge=1, le=100),
    user: User = Depends(require_employer),
    service: ApplicationService = Depends(get_application_service),
):
    return await service.list_for_job(user.id, job_id, offset, limit)


@employer_router.patch("/applications/{application_id}/status", response_model=ApplicationOut)
async def update_application_status(
    application_id: int,
    data: ApplicationStatusIn,
    user: User = Depends(require_employer),
    service: ApplicationService = Depends(get_application_service),
):
    return await service.set_status(user.id, application_id, data.status)
