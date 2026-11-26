from app.core.exceptions import NotFoundError
from app.modules.companies.entity import Company
from app.modules.companies.repository import CompanyRepository


class CompanyService:
    def __init__(self, companies: CompanyRepository) -> None:
        self._companies = companies

    async def get_mine(self, owner_id: int) -> Company:
        company = await self._companies.get_by_owner(owner_id)
        if company is None:
            raise NotFoundError("Kompaniya profili hali yaratilmagan")
        return company

    async def upsert(
        self, owner_id: int, *, name: str, description: str, city: str, website: str
    ) -> Company:
        existing = await self._companies.get_by_owner(owner_id)
        company = existing or Company(owner_id=owner_id, name=name)
        company.name = name.strip()
        company.description = description.strip()
        company.city = city.strip()
        company.website = website.strip()
        return await self._companies.save(company)
