import pytest

from app.core.enums import ApplicationStatus, JobStatus
from app.core.exceptions import ConflictError, ForbiddenError, NotFoundError


async def test_apply_creates_application(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    ali = await world.candidate()
    application = await world.app_service.apply(ali.id, job.id, "  Salom  ")
    assert application.status == ApplicationStatus.APPLIED
    assert application.cover_letter == "Salom"


async def test_cannot_apply_twice(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    ali = await world.candidate()
    await world.app_service.apply(ali.id, job.id)
    with pytest.raises(ConflictError):
        await world.app_service.apply(ali.id, job.id)


async def test_cannot_apply_to_closed_or_missing_job(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    await world.job_service.set_status(boss.id, job.id, JobStatus.CLOSED)
    ali = await world.candidate()
    with pytest.raises(NotFoundError):
        await world.app_service.apply(ali.id, job.id)
    with pytest.raises(NotFoundError):
        await world.app_service.apply(ali.id, 999)


async def test_list_mine(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    ali = await world.candidate("ali")
    vali = await world.candidate("vali")
    await world.app_service.apply(ali.id, job.id)
    await world.app_service.apply(vali.id, job.id)
    mine = await world.app_service.list_mine(ali.id)
    assert [a.candidate_id for a in mine] == [ali.id]


async def test_owner_lists_and_updates_status(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    ali = await world.candidate()
    application = await world.app_service.apply(ali.id, job.id)

    listed = await world.app_service.list_for_job(boss.id, job.id)
    assert [a.id for a in listed] == [application.id]
    updated = await world.app_service.set_status(
        boss.id, application.id, ApplicationStatus.INTERVIEW
    )
    assert updated.status == ApplicationStatus.INTERVIEW


async def test_foreign_employer_is_forbidden(world):
    boss, _ = await world.employer_with_company("boss")
    other, _ = await world.employer_with_company("other")
    job = await world.open_job(boss.id)
    ali = await world.candidate()
    application = await world.app_service.apply(ali.id, job.id)
    with pytest.raises(ForbiddenError):
        await world.app_service.list_for_job(other.id, job.id)
    with pytest.raises(ForbiddenError):
        await world.app_service.set_status(other.id, application.id, ApplicationStatus.REJECTED)


async def test_set_status_unknown_application(world):
    boss, _ = await world.employer_with_company()
    with pytest.raises(NotFoundError):
        await world.app_service.set_status(boss.id, 404, ApplicationStatus.REJECTED)


async def test_employer_can_view_candidate_only_after_application(world):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    ali = await world.candidate()
    assert not await world.app_service.employer_can_view_candidate(boss.id, ali.id)
    await world.app_service.apply(ali.id, job.id)
    assert await world.app_service.employer_can_view_candidate(boss.id, ali.id)
