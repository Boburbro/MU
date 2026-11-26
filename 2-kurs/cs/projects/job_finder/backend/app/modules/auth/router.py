from fastapi import APIRouter, Depends

from app.core.deps import get_current_user, get_user_repository
from app.modules.auth.schemas import LoginIn, RegisterIn, TokenOut
from app.modules.auth.service import AuthService
from app.modules.users.entity import User
from app.modules.users.repository import UserRepository
from app.modules.users.schemas import UserOut

router = APIRouter(prefix="/auth", tags=["auth"])


def get_auth_service(users: UserRepository = Depends(get_user_repository)) -> AuthService:
    return AuthService(users)


@router.post("/register", response_model=TokenOut, status_code=201)
async def register(data: RegisterIn, service: AuthService = Depends(get_auth_service)):
    user, token = await service.register(data.username, data.password, data.role)
    return TokenOut(access_token=token, user=UserOut.model_validate(user))


@router.post("/login", response_model=TokenOut)
async def login(data: LoginIn, service: AuthService = Depends(get_auth_service)):
    user, token = await service.login(data.username, data.password)
    return TokenOut(access_token=token, user=UserOut.model_validate(user))


@router.get("/me", response_model=UserOut)
async def me(user: User = Depends(get_current_user)):
    return user
