from app.core.enums import JobStatus
from app.core.exceptions import ForbiddenError, NotFoundError, ValidationFailedError
from app.modules.companies.entity import Company
from app.modules.companies.repository import CompanyRepository
from app.modules.jobs.entity import Job, JobFilter
from app.modules.jobs.repository import CategoryRepository, JobRepository


class JobService:
    def __init__(
        self, jobs: JobRepository, companies: CompanyRepository, categories: CategoryRepository
    ) -> None:
        self._jobs = jobs
        self._companies = companies
        self._categories = categories

    # --- ochiq (nomzod/ish beruvchi ko'radi) ---
    async def search_public(self, flt: JobFilter) -> tuple[list[Job], int]:
        flt.status = JobStatus.OPEN
        flt.limit = max(1, min(flt.limit, 50))
        return await self._jobs.search(flt), await self._jobs.count(flt)

    async def get_public(self, job_id: int) -> Job:
        job = await self._jobs.get(job_id)
        if job is None or job.status != JobStatus.OPEN:
            raise NotFoundError("Vakansiya topilmadi")
        return job

    # --- ish beruvchi ---
    async def create(self, owner_id: int, **fields) -> Job:
        company = await self._require_company(owner_id)
        await self._check_category(fields.get("category_id"))
        job = Job(company_id=company.id, **fields)
        return await self._jobs.add(job)

    async def update(self, owner_id: int, job_id: int, **fields) -> Job:
        job = await self._get_owned(owner_id, job_id)
        await self._check_category(fields.get("category_id"))
        for key, value in fields.items():
            setattr(job, key, value)
        return await self._jobs.update(job)

    async def set_status(self, owner_id: int, job_id: int, status: JobStatus) -> Job:
        job = await self._get_owned(owner_id, job_id)
        if status == JobStatus.HIDDEN or job.status == JobStatus.HIDDEN:
            raise ForbiddenError("Yashirilgan vakansiyani faqat admin boshqaradi")
        job.status = status
        return await self._jobs.update(job)

    async def list_mine(
        self, owner_id: int, offset: int = 0, limit: int = 20
    ) -> tuple[list[Job], int]:
        company = await self._companies.get_by_owner(owner_id)
        if company is None:
            return [], 0
        flt = JobFilter(status=None, company_id=company.id, offset=offset, limit=limit)
        return await self._jobs.search(flt), await self._jobs.count(flt)

    async def get_mine(self, owner_id: int, job_id: int) -> Job:
        return await self._get_owned(owner_id, job_id)

    # --- yordamchilar ---
    async def _require_company(self, owner_id: int) -> Company:
        company = await self._companies.get_by_owner(owner_id)
        if company is None:
            raise ValidationFailedError("Avval kompaniya profilini to'ldiring")
        return company

    async def _get_owned(self, owner_id: int, job_id: int) -> Job:
        job = await self._jobs.get(job_id)
        if job is None:
            raise NotFoundError("Vakansiya topilmadi")
        company = await self._companies.get_by_owner(owner_id)
        if company is None or company.id != job.company_id:
            raise ForbiddenError("Bu vakansiya sizga tegishli emas")
        return job

    async def _check_category(self, category_id: int | None) -> None:
        if category_id is not None and await self._categories.get(category_id) is None:
            raise ValidationFailedError("Kategoriya topilmadi")
