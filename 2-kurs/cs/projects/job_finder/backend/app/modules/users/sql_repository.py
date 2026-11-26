from sqlalchemy import func, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.enums import Role
from app.modules.users.entity import CandidateProfile, User
from app.modules.users.model import CandidateProfileModel, UserModel
from app.modules.users.repository import UserRepository


class SqlUserRepository(UserRepository):
    def __init__(self, session: AsyncSession) -> None:
        self._s = session

    async def get_by_id(self, user_id: int) -> User | None:
        model = await self._s.get(UserModel, user_id)
        return model.to_entity() if model else None

    async def get_by_username(self, username: str) -> User | None:
        result = await self._s.execute(select(UserModel).where(UserModel.username == username))
        model = result.scalar_one_or_none()
        return model.to_entity() if model else None

    async def add(self, user: User) -> User:
        model = UserModel.from_entity(user)
        self._s.add(model)
        await self._s.flush()
        return model.to_entity()

    async def list(self, *, offset: int, limit: int, search: str | None = None) -> list[User]:
        stmt = select(UserModel).order_by(UserModel.id.desc()).offset(offset).limit(limit)
        if search:
            stmt = stmt.where(UserModel.username.contains(search.lower()))
        result = await self._s.execute(stmt)
        return [m.to_entity() for m in result.scalars()]

    async def count(self, role: Role | None = None) -> int:
        stmt = select(func.count(UserModel.id))
        if role:
            stmt = stmt.where(UserModel.role == role.value)
        return (await self._s.execute(stmt)).scalar_one()

    async def set_active(self, user_id: int, is_active: bool) -> None:
        await self._s.execute(
            update(UserModel).where(UserModel.id == user_id).values(is_active=is_active)
        )

    async def get_profile(self, user_id: int) -> CandidateProfile | None:
        model = await self._s.get(CandidateProfileModel, user_id)
        return model.to_entity() if model else None

    async def save_profile(self, profile: CandidateProfile) -> CandidateProfile:
        model = await self._s.get(CandidateProfileModel, profile.user_id)
        if model is None:
            model = CandidateProfileModel(user_id=profile.user_id)
            self._s.add(model)
        model.full_name = profile.full_name
        model.city = profile.city
        model.about = profile.about
        model.skills = list(profile.skills)
        model.cv_path = profile.cv_path
        await self._s.flush()
        return model.to_entity()
