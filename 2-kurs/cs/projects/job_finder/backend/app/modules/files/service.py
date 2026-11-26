import uuid
from pathlib import Path

from app.core.enums import Role
from app.core.exceptions import ForbiddenError, NotFoundError, ValidationFailedError
from app.modules.applications.service import ApplicationService
from app.modules.files.storage import FileStorage
from app.modules.users.entity import User
from app.modules.users.service import UserService

ALLOWED_EXTENSIONS = {".pdf", ".doc", ".docx"}


class CvService:
    def __init__(
        self,
        users: UserService,
        applications: ApplicationService,
        storage: FileStorage,
        max_size_mb: int = 5,
    ) -> None:
        self._users = users
        self._applications = applications
        self._storage = storage
        self._max_bytes = max_size_mb * 1024 * 1024

    async def upload(self, user_id: int, filename: str, content: bytes) -> str:
        ext = Path(filename or "").suffix.lower()
        if ext not in ALLOWED_EXTENSIONS:
            raise ValidationFailedError("Faqat PDF, DOC yoki DOCX fayl yuklash mumkin")
        if not content:
            raise ValidationFailedError("Fayl bo'sh")
        if len(content) > self._max_bytes:
            raise ValidationFailedError("Fayl hajmi juda katta")
        relative = f"cv/{user_id}_{uuid.uuid4().hex}{ext}"
        self._storage.save(relative, content)
        await self._users.set_cv(user_id, relative)
        return relative

    async def locate(self, requester: User, candidate_id: int) -> Path:
        allowed = (
            requester.id == candidate_id
            or requester.role == Role.ADMIN
            or (
                requester.role == Role.EMPLOYER
                and await self._applications.employer_can_view_candidate(requester.id, candidate_id)
            )
        )
        if not allowed:
            raise ForbiddenError("Bu rezyumeni ko'rishga ruxsat yo'q")
        profile = await self._users.get_profile(candidate_id)
        if not profile.cv_path:
            raise NotFoundError("Rezyume yuklanmagan")
        path = self._storage.resolve(profile.cv_path)
        if not path.exists():
            raise NotFoundError("Rezyume fayli topilmadi")
        return path
