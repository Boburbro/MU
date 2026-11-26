from abc import ABC, abstractmethod

from app.modules.companies.entity import Company


class CompanyRepository(ABC):
    @abstractmethod
    async def get_by_id(self, company_id: int) -> Company | None: ...

    @abstractmethod
    async def get_by_owner(self, owner_id: int) -> Company | None: ...

    @abstractmethod
    async def save(self, company: Company) -> Company: ...
