import pytest

from app.core.enums import JobStatus
from app.core.exceptions import NotFoundError


async def test_add_list_remove(world):
    boss, _ = await world.employer_with_company()
    j1 = await world.open_job(boss.id, "One")
    j2 = await world.open_job(boss.id, "Two")
    ali = await world.candidate()

    await world.favorite_service.add(ali.id, j1.id)
    await world.favorite_service.add(ali.id, j2.id)
    await world.favorite_service.add(ali.id, j2.id)  # idempotent

    titles = [j.title for j in await world.favorite_service.list(ali.id)]
    assert titles == ["Two", "One"]

    await world.favorite_service.remove(ali.id, j1.id)
    assert [j.id for j in await world.favorite_service.list(ali.id)] == [j2.id]


async def test_cannot_favorite_missing_or_closed(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    await world.job_service.set_status(boss.id, job.id, JobStatus.CLOSED)
    ali = await world.candidate()
    with pytest.raises(NotFoundError):
        await world.favorite_service.add(ali.id, job.id)
    with pytest.raises(NotFoundError):
        await world.favorite_service.add(ali.id, 404)
