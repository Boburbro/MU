from app.core.enums import Role
from app.core.exceptions import (
    ConflictError,
    ForbiddenError,
    UnauthorizedError,
    ValidationFailedError,
)
from app.core.security import create_access_token, hash_password, verify_password
from app.modules.users.entity import CandidateProfile, User
from app.modules.users.repository import UserRepository


def normalize_username(username: str) -> str:
    return username.strip().lower()


class AuthService:
    def __init__(self, users: UserRepository) -> None:
        self._users = users

    async def register(self, username: str, password: str, role: Role) -> tuple[User, str]:
        if role == Role.ADMIN:
            raise ForbiddenError("Admin sifatida ro'yxatdan o'tib bo'lmaydi")
        username = normalize_username(username)
        if len(username) < 3:
            raise ValidationFailedError("Username kamida 3 ta belgi bo'lishi kerak")
        if len(password) < 6:
            raise ValidationFailedError("Parol kamida 6 ta belgi bo'lishi kerak")
        if await self._users.get_by_username(username):
            raise ConflictError("Bu username band")

        user = await self._users.add(
            User(username=username, password_hash=hash_password(password), role=role)
        )
        if role == Role.CANDIDATE:
            await self._users.save_profile(CandidateProfile(user_id=user.id))
        return user, create_access_token(user.id, user.role.value)

    async def login(self, username: str, password: str) -> tuple[User, str]:
        user = await self._users.get_by_username(normalize_username(username))
        if user is None or not verify_password(password, user.password_hash):
            raise UnauthorizedError("Username yoki parol noto'g'ri")
        if not user.is_active:
            raise ForbiddenError("Hisob bloklangan")
        return user, create_access_token(user.id, user.role.value)

    async def ensure_admin(self, username: str, password: str) -> User:
        """Admin ro'yxatdan o'tmaydi: u ishga tushishda seed qilinadi."""
        username = normalize_username(username)
        existing = await self._users.get_by_username(username)
        if existing:
            return existing
        return await self._users.add(
            User(username=username, password_hash=hash_password(password), role=Role.ADMIN)
        )
