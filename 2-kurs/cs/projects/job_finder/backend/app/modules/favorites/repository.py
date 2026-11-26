from abc import ABC, abstractmethod


class FavoriteRepository(ABC):
    @abstractmethod
    async def add(self, user_id: int, job_id: int) -> None: ...

    @abstractmethod
    async def remove(self, user_id: int, job_id: int) -> None: ...

    @abstractmethod
    async def exists(self, user_id: int, job_id: int) -> bool: ...

    @abstractmethod
    async def list_job_ids(self, user_id: int, offset: int, limit: int) -> list[int]: ...
