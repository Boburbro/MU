from fastapi import APIRouter, Depends
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.database import get_session
from app.core.deps import require_employer
from app.modules.companies.repository import CompanyRepository
from app.modules.companies.schemas import CompanyIn, CompanyOut
from app.modules.companies.service import CompanyService
from app.modules.companies.sql_repository import SqlCompanyRepository
from app.modules.users.entity import User

router = APIRouter(prefix="/employer/company", tags=["employer"])


def get_company_repository(session: AsyncSession = Depends(get_session)) -> CompanyRepository:
    return SqlCompanyRepository(session)


def get_company_service(
    repo: CompanyRepository = Depends(get_company_repository),
) -> CompanyService:
    return CompanyService(repo)


@router.get("", response_model=CompanyOut)
async def get_my_company(
    user: User = Depends(require_employer), service: CompanyService = Depends(get_company_service)
):
    return await service.get_mine(user.id)


@router.put("", response_model=CompanyOut)
async def upsert_my_company(
    data: CompanyIn,
    user: User = Depends(require_employer),
    service: CompanyService = Depends(get_company_service),
):
    return await service.upsert(user.id, **data.model_dump())
