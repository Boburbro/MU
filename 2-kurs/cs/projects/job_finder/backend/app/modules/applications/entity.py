from dataclasses import dataclass
from datetime import datetime

from app.core.enums import ApplicationStatus


@dataclass(slots=True)
class Application:
    job_id: int
    candidate_id: int
    cover_letter: str = ""
    status: ApplicationStatus = ApplicationStatus.APPLIED
    id: int | None = None
    created_at: datetime | None = None
    job_title: str = ""
    company_name: str = ""
    candidate_username: str = ""
