from fastapi import APIRouter, Depends, UploadFile
from fastapi.responses import FileResponse

from app.core.config import get_settings
from app.core.deps import get_current_user, get_user_repository, require_candidate
from app.modules.applications.router import get_application_service
from app.modules.applications.service import ApplicationService
from app.modules.files.service import CvService
from app.modules.files.storage import LocalFileStorage
from app.modules.users.entity import User
from app.modules.users.repository import UserRepository
from app.modules.users.schemas import ProfileOut
from app.modules.users.service import UserService

router = APIRouter(tags=["files"])


def get_cv_service(
    users: UserRepository = Depends(get_user_repository),
    applications: ApplicationService = Depends(get_application_service),
) -> CvService:
    settings = get_settings()
    return CvService(
        UserService(users),
        applications,
        LocalFileStorage(settings.upload_dir),
        settings.max_cv_size_mb,
    )


@router.post("/candidate/profile/cv", response_model=ProfileOut)
async def upload_cv(
    file: UploadFile,
    user: User = Depends(require_candidate),
    service: CvService = Depends(get_cv_service),
    users: UserRepository = Depends(get_user_repository),
):
    await service.upload(user.id, file.filename or "", await file.read())
    return await UserService(users).get_profile(user.id)


@router.get("/files/cv/{candidate_id}")
async def download_cv(
    candidate_id: int,
    user: User = Depends(get_current_user),
    service: CvService = Depends(get_cv_service),
):
    return FileResponse(await service.locate(user, candidate_id))
