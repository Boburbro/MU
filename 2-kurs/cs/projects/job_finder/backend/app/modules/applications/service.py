from app.core.enums import ApplicationStatus, JobStatus
from app.core.exceptions import ConflictError, ForbiddenError, NotFoundError
from app.modules.applications.entity import Application
from app.modules.applications.repository import ApplicationRepository
from app.modules.companies.repository import CompanyRepository
from app.modules.jobs.entity import Job
from app.modules.jobs.repository import JobRepository


class ApplicationService:
    def __init__(
        self, apps: ApplicationRepository, jobs: JobRepository, companies: CompanyRepository
    ) -> None:
        self._apps = apps
        self._jobs = jobs
        self._companies = companies

    async def apply(self, candidate_id: int, job_id: int, cover_letter: str = "") -> Application:
        job = await self._jobs.get(job_id)
        if job is None or job.status != JobStatus.OPEN:
            raise NotFoundError("Vakansiya topilmadi yoki yopilgan")
        if await self._apps.find(job_id, candidate_id):
            raise ConflictError("Siz bu vakansiyaga allaqachon ariza yuborgansiz")
        return await self._apps.add(
            Application(job_id=job_id, candidate_id=candidate_id, cover_letter=cover_letter.strip())
        )

    async def list_mine(
        self, candidate_id: int, offset: int = 0, limit: int = 20
    ) -> list[Application]:
        return await self._apps.list_by_candidate(candidate_id, offset, limit)

    async def list_for_job(
        self, owner_id: int, job_id: int, offset: int = 0, limit: int = 50
    ) -> list[Application]:
        await self._get_owned_job(owner_id, job_id)
        return await self._apps.list_by_job(job_id, offset, limit)

    async def set_status(
        self, owner_id: int, application_id: int, status: ApplicationStatus
    ) -> Application:
        application = await self._apps.get(application_id)
        if application is None:
            raise NotFoundError("Ariza topilmadi")
        await self._get_owned_job(owner_id, application.job_id)
        return await self._apps.set_status(application_id, status)

    async def employer_can_view_candidate(self, owner_id: int, candidate_id: int) -> bool:
        company = await self._companies.get_by_owner(owner_id)
        if company is None:
            return False
        return await self._apps.exists_for_company(company.id, candidate_id)

    async def _get_owned_job(self, owner_id: int, job_id: int) -> Job:
        job = await self._jobs.get(job_id)
        if job is None:
            raise NotFoundError("Vakansiya topilmadi")
        company = await self._companies.get_by_owner(owner_id)
        if company is None or company.id != job.company_id:
            raise ForbiddenError("Bu vakansiya sizga tegishli emas")
        return job
