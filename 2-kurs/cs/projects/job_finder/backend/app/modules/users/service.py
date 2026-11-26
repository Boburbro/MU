from app.core.exceptions import NotFoundError
from app.modules.users.entity import CandidateProfile, User
from app.modules.users.repository import UserRepository


class UserService:
    def __init__(self, users: UserRepository) -> None:
        self._users = users

    async def get(self, user_id: int) -> User:
        user = await self._users.get_by_id(user_id)
        if user is None:
            raise NotFoundError("Foydalanuvchi topilmadi")
        return user

    async def get_profile(self, user_id: int) -> CandidateProfile:
        profile = await self._users.get_profile(user_id)
        return profile or CandidateProfile(user_id=user_id)

    async def update_profile(
        self, user_id: int, *, full_name: str, city: str, about: str, skills: list[str]
    ) -> CandidateProfile:
        profile = await self.get_profile(user_id)
        profile.full_name = full_name.strip()
        profile.city = city.strip()
        profile.about = about.strip()
        profile.skills = _clean_skills(skills)
        return await self._users.save_profile(profile)

    async def set_cv(self, user_id: int, cv_path: str) -> CandidateProfile:
        profile = await self.get_profile(user_id)
        profile.cv_path = cv_path
        return await self._users.save_profile(profile)


def _clean_skills(skills: list[str]) -> list[str]:
    seen: dict[str, str] = {}
    for raw in skills:
        skill = raw.strip()
        if skill:
            seen.setdefault(skill.lower(), skill)
    return list(seen.values())
