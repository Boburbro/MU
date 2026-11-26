from dataclasses import dataclass
from datetime import datetime

from app.core.enums import JobStatus, JobType


@dataclass(slots=True)
class Category:
    name: str
    id: int | None = None


@dataclass(slots=True)
class Job:
    company_id: int
    title: str
    description: str
    category_id: int | None = None
    requirements: str = ""
    city: str = ""
    job_type: JobType = JobType.FULL_TIME
    salary_min: int | None = None
    salary_max: int | None = None
    status: JobStatus = JobStatus.OPEN
    id: int | None = None
    created_at: datetime | None = None
    company_name: str = ""
    category_name: str = ""


@dataclass(slots=True)
class JobFilter:
    query: str | None = None
    category_id: int | None = None
    city: str | None = None
    job_type: JobType | None = None
    salary_min: int | None = None
    status: JobStatus | None = JobStatus.OPEN
    company_id: int | None = None
    offset: int = 0
    limit: int = 20
