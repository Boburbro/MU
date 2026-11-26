from datetime import datetime

from pydantic import BaseModel, ConfigDict, Field

from app.core.enums import ApplicationStatus


class ApplyIn(BaseModel):
    job_id: int
    cover_letter: str = Field(default="", max_length=4000)


class ApplicationOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: int
    job_id: int
    job_title: str
    company_name: str
    candidate_id: int
    candidate_username: str
    cover_letter: str
    status: ApplicationStatus
    created_at: datetime | None = None


class ApplicationStatusIn(BaseModel):
    status: ApplicationStatus
