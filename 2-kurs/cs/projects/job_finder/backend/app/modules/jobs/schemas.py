from datetime import datetime

from pydantic import BaseModel, ConfigDict, Field, model_validator

from app.core.enums import JobStatus, JobType


class CategoryOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: int
    name: str


class JobIn(BaseModel):
    title: str = Field(min_length=3, max_length=160)
    description: str = Field(min_length=10, max_length=8000)
    requirements: str = Field(default="", max_length=8000)
    category_id: int | None = None
    city: str = Field(default="", max_length=80)
    job_type: JobType = JobType.FULL_TIME
    salary_min: int | None = Field(default=None, ge=0)
    salary_max: int | None = Field(default=None, ge=0)

    @model_validator(mode="after")
    def _salary_range(self):
        if (
            self.salary_min is not None
            and self.salary_max is not None
            and self.salary_min > self.salary_max
        ):
            raise ValueError("salary_min salary_max dan katta bo'lmasligi kerak")
        return self


class JobOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: int
    company_id: int
    company_name: str
    category_id: int | None
    category_name: str
    title: str
    description: str
    requirements: str
    city: str
    job_type: JobType
    salary_min: int | None
    salary_max: int | None
    status: JobStatus
    created_at: datetime | None = None


class JobPage(BaseModel):
    items: list[JobOut]
    total: int
    offset: int
    limit: int


class JobStatusIn(BaseModel):
    status: JobStatus
