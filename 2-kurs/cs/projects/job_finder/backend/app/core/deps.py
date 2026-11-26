from collections.abc import Callable

from fastapi import Depends
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.database import get_session
from app.core.enums import Role
from app.core.exceptions import ForbiddenError, UnauthorizedError
from app.core.security import decode_access_token
from app.modules.users.entity import User
from app.modules.users.repository import UserRepository
from app.modules.users.sql_repository import SqlUserRepository

_bearer = HTTPBearer(auto_error=False)


def get_user_repository(session: AsyncSession = Depends(get_session)) -> UserRepository:
    return SqlUserRepository(session)


async def get_current_user(
    creds: HTTPAuthorizationCredentials | None = Depends(_bearer),
    users: UserRepository = Depends(get_user_repository),
) -> User:
    if creds is None:
        raise UnauthorizedError("Token yuborilmagan")
    payload = decode_access_token(creds.credentials)
    user = await users.get_by_id(int(payload["sub"]))
    if user is None or not user.is_active:
        raise UnauthorizedError("Foydalanuvchi topilmadi yoki bloklangan")
    return user


def require_roles(*roles: Role) -> Callable[..., User]:
    async def checker(user: User = Depends(get_current_user)) -> User:
        if user.role not in roles:
            raise ForbiddenError("Bu amal sizning rolingiz uchun ruxsat etilmagan")
        return user

    return checker


require_candidate = require_roles(Role.CANDIDATE)
require_employer = require_roles(Role.EMPLOYER)
require_admin = require_roles(Role.ADMIN)
