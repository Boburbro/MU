"""Servis unit testlari uchun xotiradagi (in-memory) repository'lar."""

from pathlib import Path

from app.core.enums import ApplicationStatus, Role
from app.modules.applications.entity import Application
from app.modules.applications.repository import ApplicationRepository
from app.modules.companies.entity import Company
from app.modules.companies.repository import CompanyRepository
from app.modules.favorites.repository import FavoriteRepository
from app.modules.files.storage import FileStorage
from app.modules.jobs.entity import Category, Job, JobFilter
from app.modules.jobs.repository import CategoryRepository, JobRepository
from app.modules.users.entity import CandidateProfile, User
from app.modules.users.repository import UserRepository


class FakeUserRepository(UserRepository):
    def __init__(self) -> None:
        self.users: dict[int, User] = {}
        self.profiles: dict[int, CandidateProfile] = {}
        self._next = 1

    async def get_by_id(self, user_id):
        return self.users.get(user_id)

    async def get_by_username(self, username):
        return next((u for u in self.users.values() if u.username == username), None)

    async def add(self, user):
        user.id = self._next
        self._next += 1
        self.users[user.id] = user
        return user

    async def list(self, *, offset, limit, search=None):
        items = [u for u in self.users.values() if not search or search in u.username]
        return items[offset : offset + limit]

    async def count(self, role: Role | None = None):
        return sum(1 for u in self.users.values() if role is None or u.role == role)

    async def set_active(self, user_id, is_active):
        self.users[user_id].is_active = is_active

    async def get_profile(self, user_id):
        return self.profiles.get(user_id)

    async def save_profile(self, profile):
        self.profiles[profile.user_id] = profile
        return profile


class FakeCompanyRepository(CompanyRepository):
    def __init__(self) -> None:
        self.items: dict[int, Company] = {}
        self._next = 1

    async def get_by_id(self, company_id):
        return self.items.get(company_id)

    async def get_by_owner(self, owner_id):
        return next((c for c in self.items.values() if c.owner_id == owner_id), None)

    async def save(self, company):
        if company.id is None:
            company.id = self._next
            self._next += 1
        self.items[company.id] = company
        return company


class FakeCategoryRepository(CategoryRepository):
    def __init__(self) -> None:
        self.items: dict[int, Category] = {}
        self._next = 1

    async def list(self):
        return sorted(self.items.values(), key=lambda c: c.name)

    async def get(self, category_id):
        return self.items.get(category_id)

    async def get_by_name(self, name):
        return next((c for c in self.items.values() if c.name == name), None)

    async def add(self, category):
        category.id = self._next
        self._next += 1
        self.items[category.id] = category
        return category

    async def delete(self, category_id):
        self.items.pop(category_id, None)


class FakeJobRepository(JobRepository):
    def __init__(self) -> None:
        self.items: dict[int, Job] = {}
        self._next = 1

    async def add(self, job):
        job.id = self._next
        self._next += 1
        self.items[job.id] = job
        return job

    async def get(self, job_id):
        return self.items.get(job_id)

    async def update(self, job):
        self.items[job.id] = job
        return job

    async def delete(self, job_id):
        self.items.pop(job_id, None)

    def _filtered(self, flt: JobFilter) -> list[Job]:
        out = []
        for job in self.items.values():
            if flt.status and job.status != flt.status:
                continue
            if flt.company_id and job.company_id != flt.company_id:
                continue
            if flt.category_id and job.category_id != flt.category_id:
                continue
            if flt.job_type and job.job_type != flt.job_type:
                continue
            if flt.query and flt.query.lower() not in job.title.lower():
                continue
            out.append(job)
        return sorted(out, key=lambda j: j.id, reverse=True)

    async def search(self, flt):
        return self._filtered(flt)[flt.offset : flt.offset + flt.limit]

    async def count(self, flt):
        return len(self._filtered(flt))

    async def get_many(self, job_ids):
        return [self.items[i] for i in job_ids if i in self.items]


class FakeApplicationRepository(ApplicationRepository):
    def __init__(self, jobs: FakeJobRepository) -> None:
        self.items: dict[int, Application] = {}
        self._jobs = jobs
        self._next = 1

    async def add(self, application):
        application.id = self._next
        self._next += 1
        self.items[application.id] = application
        return application

    async def get(self, application_id):
        return self.items.get(application_id)

    async def find(self, job_id, candidate_id):
        return next(
            (
                a
                for a in self.items.values()
                if a.job_id == job_id and a.candidate_id == candidate_id
            ),
            None,
        )

    async def list_by_candidate(self, candidate_id, offset, limit):
        items = [a for a in self.items.values() if a.candidate_id == candidate_id]
        return items[offset : offset + limit]

    async def list_by_job(self, job_id, offset, limit):
        items = [a for a in self.items.values() if a.job_id == job_id]
        return items[offset : offset + limit]

    async def set_status(self, application_id, status: ApplicationStatus):
        self.items[application_id].status = status
        return self.items[application_id]

    async def exists_for_company(self, company_id, candidate_id):
        return any(
            a.candidate_id == candidate_id and self._jobs.items[a.job_id].company_id == company_id
            for a in self.items.values()
        )

    async def count(self):
        return len(self.items)


class FakeFavoriteRepository(FavoriteRepository):
    def __init__(self) -> None:
        self.pairs: list[tuple[int, int]] = []

    async def add(self, user_id, job_id):
        if (user_id, job_id) not in self.pairs:
            self.pairs.append((user_id, job_id))

    async def remove(self, user_id, job_id):
        if (user_id, job_id) in self.pairs:
            self.pairs.remove((user_id, job_id))

    async def exists(self, user_id, job_id):
        return (user_id, job_id) in self.pairs

    async def list_job_ids(self, user_id, offset, limit):
        ids = [j for u, j in reversed(self.pairs) if u == user_id]
        return ids[offset : offset + limit]


class FakeStorage(FileStorage):
    def __init__(self, root: Path) -> None:
        self._root = root

    def save(self, relative_path, content):
        target = self._root / relative_path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content)
        return relative_path

    def resolve(self, relative_path):
        return self._root / relative_path
