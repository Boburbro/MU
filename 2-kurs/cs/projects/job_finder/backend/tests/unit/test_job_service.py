import pytest

from app.core.enums import JobStatus, Role
from app.core.exceptions import ForbiddenError, NotFoundError, ValidationFailedError
from app.modules.jobs.entity import Category, JobFilter


async def test_create_requires_company(world):
    user, _ = await world.auth.register("boss", "secret1", Role.EMPLOYER)
    with pytest.raises(ValidationFailedError):
        await world.job_service.create(user.id, title="Dev", description="Long enough text")


async def test_create_validates_category(world):
    boss, _ = await world.employer_with_company()
    with pytest.raises(ValidationFailedError):
        await world.job_service.create(
            boss.id, title="Dev", description="Long enough text", category_id=999
        )


async def test_create_with_category(world):
    boss, company = await world.employer_with_company()
    category = await world.categories.add(Category(name="IT"))
    job = await world.job_service.create(
        boss.id, title="Dev", description="Long enough text", category_id=category.id
    )
    assert job.company_id == company.id and job.status == JobStatus.OPEN


async def test_public_search_only_returns_open(world):
    boss, _ = await world.employer_with_company()
    a = await world.open_job(boss.id, "Python dev")
    b = await world.open_job(boss.id, "Flutter dev")
    await world.job_service.set_status(boss.id, b.id, JobStatus.CLOSED)

    items, total = await world.job_service.search_public(JobFilter(status=None))
    assert [j.id for j in items] == [a.id] and total == 1


async def test_public_search_query_and_limit_clamped(world):
    boss, _ = await world.employer_with_company()
    await world.open_job(boss.id, "Python dev")
    await world.open_job(boss.id, "Flutter dev")
    items, _ = await world.job_service.search_public(JobFilter(query="flutter", limit=9999))
    assert [j.title for j in items] == ["Flutter dev"]


async def test_get_public_closed_job_not_found(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    await world.job_service.set_status(boss.id, job.id, JobStatus.CLOSED)
    with pytest.raises(NotFoundError):
        await world.job_service.get_public(job.id)


async def test_other_employer_cannot_edit(world):
    boss, _ = await world.employer_with_company("boss")
    other, _ = await world.employer_with_company("other")
    job = await world.open_job(boss.id)
    with pytest.raises(ForbiddenError):
        await world.job_service.update(other.id, job.id, title="Hacked")


async def test_update_changes_fields(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    updated = await world.job_service.update(boss.id, job.id, title="Senior dev", city="Tashkent")
    assert updated.title == "Senior dev" and updated.city == "Tashkent"


async def test_owner_cannot_unhide_moderated_job(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    job.status = JobStatus.HIDDEN
    with pytest.raises(ForbiddenError):
        await world.job_service.set_status(boss.id, job.id, JobStatus.OPEN)


async def test_owner_cannot_hide_job_himself(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    with pytest.raises(ForbiddenError):
        await world.job_service.set_status(boss.id, job.id, JobStatus.HIDDEN)


async def test_list_mine_includes_closed(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    await world.job_service.set_status(boss.id, job.id, JobStatus.CLOSED)
    items, total = await world.job_service.list_mine(boss.id)
    assert total == 1 and items[0].status == JobStatus.CLOSED


async def test_list_mine_without_company_is_empty(world):
    assert await world.job_service.list_mine(123) == ([], 0)
