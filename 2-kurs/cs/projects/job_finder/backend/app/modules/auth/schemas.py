from pydantic import BaseModel, Field, field_validator

from app.core.enums import Role
from app.modules.users.schemas import UserOut

USERNAME_PATTERN = r"^[a-zA-Z0-9_.]{3,32}$"


class RegisterIn(BaseModel):
    username: str = Field(pattern=USERNAME_PATTERN)
    password: str = Field(min_length=6, max_length=128)
    role: Role

    @field_validator("role")
    @classmethod
    def _no_admin(cls, value: Role) -> Role:
        if value == Role.ADMIN:
            raise ValueError("Admin sifatida ro'yxatdan o'tib bo'lmaydi")
        return value


class LoginIn(BaseModel):
    username: str
    password: str


class TokenOut(BaseModel):
    access_token: str
    token_type: str = "bearer"
    user: UserOut
