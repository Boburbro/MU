from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.modules.companies.entity import Company
from app.modules.companies.model import CompanyModel
from app.modules.companies.repository import CompanyRepository


class SqlCompanyRepository(CompanyRepository):
    def __init__(self, session: AsyncSession) -> None:
        self._s = session

    async def get_by_id(self, company_id: int) -> Company | None:
        model = await self._s.get(CompanyModel, company_id)
        return model.to_entity() if model else None

    async def get_by_owner(self, owner_id: int) -> Company | None:
        result = await self._s.execute(
            select(CompanyModel).where(CompanyModel.owner_id == owner_id)
        )
        model = result.scalar_one_or_none()
        return model.to_entity() if model else None

    async def save(self, company: Company) -> Company:
        model = await self._s.get(CompanyModel, company.id) if company.id else None
        if model is None:
            model = CompanyModel(owner_id=company.owner_id)
            self._s.add(model)
        model.name = company.name
        model.description = company.description
        model.city = company.city
        model.website = company.website
        await self._s.flush()
        return model.to_entity()
