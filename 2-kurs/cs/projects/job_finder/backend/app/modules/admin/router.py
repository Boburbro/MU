from fastapi import APIRouter, Depends, Query, Response

from app.core.deps import get_user_repository, require_admin
from app.core.enums import JobStatus, JobType
from app.modules.admin.schemas import CategoryIn, StatsOut, UserActiveIn
from app.modules.admin.service import AdminService
from app.modules.applications.router import get_application_repository
from app.modules.jobs.entity import JobFilter
from app.modules.jobs.router import get_category_repository, get_job_repository
from app.modules.jobs.schemas import CategoryOut, JobOut, JobPage, JobStatusIn
from app.modules.users.schemas import UserOut

router = APIRouter(prefix="/admin", tags=["admin"], dependencies=[Depends(require_admin)])


def get_admin_service(
    users=Depends(get_user_repository),
    jobs=Depends(get_job_repository),
    apps=Depends(get_application_repository),
    categories=Depends(get_category_repository),
) -> AdminService:
    return AdminService(users, jobs, apps, categories)


@router.get("/stats", response_model=StatsOut)
async def stats(service: AdminService = Depends(get_admin_service)):
    return await service.stats()


@router.get("/users", response_model=list[UserOut])
async def list_users(
    search: str | None = None,
    offset: int = Query(default=0, ge=0),
    limit: int = Query(default=20, ge=1, le=100),
    service: AdminService = Depends(get_admin_service),
):
    return await service.list_users(offset, limit, search)


@router.patch("/users/{user_id}/active", response_model=UserOut)
async def set_user_active(
    user_id: int, data: UserActiveIn, service: AdminService = Depends(get_admin_service)
):
    return await service.set_user_active(user_id, data.is_active)


@router.get("/jobs", response_model=JobPage)
async def list_jobs(
    q: str | None = None,
    status: JobStatus | None = None,
    job_type: JobType | None = None,
    offset: int = Query(default=0, ge=0),
    limit: int = Query(default=20, ge=1, le=100),
    service: AdminService = Depends(get_admin_service),
):
    flt = JobFilter(query=q, status=status, job_type=job_type, offset=offset, limit=limit)
    items, total = await service.list_jobs(flt)
    return JobPage(items=items, total=total, offset=offset, limit=limit)


@router.patch("/jobs/{job_id}/status", response_model=JobOut)
async def set_job_status(
    job_id: int, data: JobStatusIn, service: AdminService = Depends(get_admin_service)
):
    return await service.set_job_status(job_id, data.status)


@router.delete("/jobs/{job_id}", status_code=204)
async def delete_job(job_id: int, service: AdminService = Depends(get_admin_service)):
    await service.delete_job(job_id)
    return Response(status_code=204)


@router.post("/categories", response_model=CategoryOut, status_code=201)
async def add_category(data: CategoryIn, service: AdminService = Depends(get_admin_service)):
    return await service.add_category(data.name)


@router.delete("/categories/{category_id}", status_code=204)
async def delete_category(category_id: int, service: AdminService = Depends(get_admin_service)):
    await service.delete_category(category_id)
    return Response(status_code=204)
