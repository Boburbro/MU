from fastapi import APIRouter, Depends

from app.core.deps import get_user_repository, require_candidate
from app.modules.users.entity import User
from app.modules.users.repository import UserRepository
from app.modules.users.schemas import ProfileOut, ProfileUpdate
from app.modules.users.service import UserService

router = APIRouter(prefix="/candidate/profile", tags=["candidate"])


def get_user_service(users: UserRepository = Depends(get_user_repository)) -> UserService:
    return UserService(users)


@router.get("", response_model=ProfileOut)
async def get_profile(
    user: User = Depends(require_candidate), service: UserService = Depends(get_user_service)
):
    return await service.get_profile(user.id)


@router.put("", response_model=ProfileOut)
async def update_profile(
    data: ProfileUpdate,
    user: User = Depends(require_candidate),
    service: UserService = Depends(get_user_service),
):
    return await service.update_profile(user.id, **data.model_dump())
