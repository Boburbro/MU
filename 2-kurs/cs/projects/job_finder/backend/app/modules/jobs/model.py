from sqlalchemy import ForeignKey, Integer, String, Text
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.core.database import Base, TimestampMixin
from app.core.enums import JobStatus, JobType
from app.modules.companies.model import CompanyModel
from app.modules.jobs.entity import Category, Job


class CategoryModel(Base):
    __tablename__ = "categories"

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    name: Mapped[str] = mapped_column(String(80), unique=True)

    def to_entity(self) -> Category:
        return Category(id=self.id, name=self.name)


class JobModel(TimestampMixin, Base):
    __tablename__ = "jobs"

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    company_id: Mapped[int] = mapped_column(
        ForeignKey("companies.id", ondelete="CASCADE"), index=True
    )
    category_id: Mapped[int | None] = mapped_column(
        ForeignKey("categories.id", ondelete="SET NULL"), nullable=True, index=True
    )
    title: Mapped[str] = mapped_column(String(160), index=True)
    description: Mapped[str] = mapped_column(Text)
    requirements: Mapped[str] = mapped_column(Text, default="")
    city: Mapped[str] = mapped_column(String(80), default="", index=True)
    job_type: Mapped[str] = mapped_column(String(16), default=JobType.FULL_TIME.value)
    salary_min: Mapped[int | None] = mapped_column(Integer, nullable=True)
    salary_max: Mapped[int | None] = mapped_column(Integer, nullable=True)
    status: Mapped[str] = mapped_column(String(16), default=JobStatus.OPEN.value, index=True)

    company: Mapped[CompanyModel] = relationship(lazy="joined")
    category: Mapped[CategoryModel | None] = relationship(lazy="joined")

    def to_entity(self) -> Job:
        return Job(
            id=self.id,
            company_id=self.company_id,
            category_id=self.category_id,
            title=self.title,
            description=self.description,
            requirements=self.requirements,
            city=self.city,
            job_type=JobType(self.job_type),
            salary_min=self.salary_min,
            salary_max=self.salary_max,
            status=JobStatus(self.status),
            created_at=self.created_at,
            company_name=self.company.name if self.company else "",
            category_name=self.category.name if self.category else "",
        )

    def apply_entity(self, job: Job) -> None:
        self.company_id = job.company_id
        self.category_id = job.category_id
        self.title = job.title
        self.description = job.description
        self.requirements = job.requirements
        self.city = job.city
        self.job_type = job.job_type.value
        self.salary_min = job.salary_min
        self.salary_max = job.salary_max
        self.status = job.status.value
