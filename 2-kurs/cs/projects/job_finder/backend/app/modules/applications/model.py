from sqlalchemy import ForeignKey, Integer, String, Text, UniqueConstraint
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.core.database import Base, TimestampMixin
from app.core.enums import ApplicationStatus
from app.modules.applications.entity import Application
from app.modules.jobs.model import JobModel
from app.modules.users.model import UserModel


class ApplicationModel(TimestampMixin, Base):
    __tablename__ = "applications"
    __table_args__ = (
        UniqueConstraint("job_id", "candidate_id", name="uq_application_job_candidate"),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    job_id: Mapped[int] = mapped_column(ForeignKey("jobs.id", ondelete="CASCADE"), index=True)
    candidate_id: Mapped[int] = mapped_column(
        ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    cover_letter: Mapped[str] = mapped_column(Text, default="")
    status: Mapped[str] = mapped_column(String(16), default=ApplicationStatus.APPLIED.value)

    job: Mapped[JobModel] = relationship(lazy="joined")
    candidate: Mapped[UserModel] = relationship(lazy="joined")

    def to_entity(self) -> Application:
        return Application(
            id=self.id,
            job_id=self.job_id,
            candidate_id=self.candidate_id,
            cover_letter=self.cover_letter,
            status=ApplicationStatus(self.status),
            created_at=self.created_at,
            job_title=self.job.title if self.job else "",
            company_name=self.job.company.name if self.job and self.job.company else "",
            candidate_username=self.candidate.username if self.candidate else "",
        )
