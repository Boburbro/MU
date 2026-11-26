from abc import ABC, abstractmethod

from app.modules.jobs.entity import Category, Job, JobFilter


class JobRepository(ABC):
    @abstractmethod
    async def add(self, job: Job) -> Job: ...

    @abstractmethod
    async def get(self, job_id: int) -> Job | None: ...

    @abstractmethod
    async def update(self, job: Job) -> Job: ...

    @abstractmethod
    async def delete(self, job_id: int) -> None: ...

    @abstractmethod
    async def search(self, flt: JobFilter) -> list[Job]: ...

    @abstractmethod
    async def count(self, flt: JobFilter) -> int: ...

    @abstractmethod
    async def get_many(self, job_ids: list[int]) -> list[Job]: ...


class CategoryRepository(ABC):
    @abstractmethod
    async def list(self) -> list[Category]: ...

    @abstractmethod
    async def get(self, category_id: int) -> Category | None: ...

    @abstractmethod
    async def get_by_name(self, name: str) -> Category | None: ...

    @abstractmethod
    async def add(self, category: Category) -> Category: ...

    @abstractmethod
    async def delete(self, category_id: int) -> None: ...
