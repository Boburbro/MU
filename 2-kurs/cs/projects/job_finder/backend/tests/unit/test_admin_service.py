import pytest

from app.core.enums import JobStatus
from app.core.exceptions import ConflictError, ForbiddenError, NotFoundError
from app.modules.admin.service import AdminService
from app.modules.jobs.entity import JobFilter


@pytest.fixture
def admin(world):
    return AdminService(world.users, world.jobs, world.apps, world.categories)


async def test_stats(world, admin):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    ali = await world.candidate()
    await world.app_service.apply(ali.id, job.id)
    assert await admin.stats() == {
        "candidates": 1,
        "employers": 1,
        "jobs": 1,
        "open_jobs": 1,
        "applications": 1,
    }


async def test_block_and_unblock_user(world, admin):
    ali = await world.candidate()
    assert (await admin.set_user_active(ali.id, False)).is_active is False
    assert (await admin.set_user_active(ali.id, True)).is_active is True


async def test_cannot_block_admin_or_unknown(world, admin):
    root = await world.auth.ensure_admin("admin", "admin12345")
    with pytest.raises(ForbiddenError):
        await admin.set_user_active(root.id, False)
    with pytest.raises(NotFoundError):
        await admin.set_user_active(404, False)


async def test_list_users_search(world, admin):
    await world.candidate("alice")
    await world.candidate("bob")
    assert [u.username for u in await admin.list_users(search="ali")] == ["alice"]


async def test_hide_then_job_vanishes_from_public(world, admin):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    await admin.set_job_status(job.id, JobStatus.HIDDEN)
    items, _ = await world.job_service.search_public(JobFilter())
    assert items == []
    all_items, total = await admin.list_jobs(JobFilter(status=None))
    assert total == 1 and all_items[0].status == JobStatus.HIDDEN


async def test_delete_job(world, admin):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    await admin.delete_job(job.id)
    with pytest.raises(NotFoundError):
        await admin.delete_job(job.id)


async def test_categories_crud(world, admin):
    category = await admin.add_category("  Legal ")
    assert category.name == "Legal"
    with pytest.raises(ConflictError):
        await admin.add_category("Legal")
    await admin.delete_category(category.id)
    with pytest.raises(NotFoundError):
        await admin.delete_category(category.id)
