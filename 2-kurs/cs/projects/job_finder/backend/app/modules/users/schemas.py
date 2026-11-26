from datetime import datetime

from pydantic import BaseModel, ConfigDict, Field

from app.core.enums import Role


class UserOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: int
    username: str
    role: Role
    is_active: bool
    created_at: datetime | None = None


class ProfileOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    user_id: int
    full_name: str
    city: str
    about: str
    skills: list[str]
    cv_path: str | None


class ProfileUpdate(BaseModel):
    full_name: str = Field(default="", max_length=120)
    city: str = Field(default="", max_length=80)
    about: str = Field(default="", max_length=4000)
    skills: list[str] = Field(default_factory=list, max_length=50)
