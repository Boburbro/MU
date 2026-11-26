from abc import ABC, abstractmethod

from app.core.enums import Role
from app.modules.users.entity import CandidateProfile, User


class UserRepository(ABC):
    @abstractmethod
    async def get_by_id(self, user_id: int) -> User | None: ...

    @abstractmethod
    async def get_by_username(self, username: str) -> User | None: ...

    @abstractmethod
    async def add(self, user: User) -> User: ...

    @abstractmethod
    async def list(self, *, offset: int, limit: int, search: str | None = None) -> list[User]: ...

    @abstractmethod
    async def count(self, role: Role | None = None) -> int: ...

    @abstractmethod
    async def set_active(self, user_id: int, is_active: bool) -> None: ...

    @abstractmethod
    async def get_profile(self, user_id: int) -> CandidateProfile | None: ...

    @abstractmethod
    async def save_profile(self, profile: CandidateProfile) -> CandidateProfile: ...
