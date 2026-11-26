from pydantic import BaseModel, Field


class StatsOut(BaseModel):
    candidates: int
    employers: int
    jobs: int
    open_jobs: int
    applications: int


class UserActiveIn(BaseModel):
    is_active: bool


class CategoryIn(BaseModel):
    name: str = Field(min_length=2, max_length=80)
