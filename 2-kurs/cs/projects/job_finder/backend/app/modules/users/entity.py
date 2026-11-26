from dataclasses import dataclass, field
from datetime import datetime

from app.core.enums import Role


@dataclass(slots=True)
class User:
    username: str
    password_hash: str
    role: Role
    id: int | None = None
    is_active: bool = True
    created_at: datetime | None = None


@dataclass(slots=True)
class CandidateProfile:
    user_id: int
    full_name: str = ""
    city: str = ""
    about: str = ""
    skills: list[str] = field(default_factory=list)
    cv_path: str | None = None
