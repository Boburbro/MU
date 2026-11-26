from abc import ABC, abstractmethod

from app.core.enums import ApplicationStatus
from app.modules.applications.entity import Application


class ApplicationRepository(ABC):
    @abstractmethod
    async def add(self, application: Application) -> Application: ...

    @abstractmethod
    async def get(self, application_id: int) -> Application | None: ...

    @abstractmethod
    async def find(self, job_id: int, candidate_id: int) -> Application | None: ...

    @abstractmethod
    async def list_by_candidate(
        self, candidate_id: int, offset: int, limit: int
    ) -> list[Application]: ...

    @abstractmethod
    async def list_by_job(self, job_id: int, offset: int, limit: int) -> list[Application]: ...

    @abstractmethod
    async def set_status(self, application_id: int, status: ApplicationStatus) -> Application: ...

    @abstractmethod
    async def exists_for_company(self, company_id: int, candidate_id: int) -> bool: ...

    @abstractmethod
    async def count(self) -> int: ...
