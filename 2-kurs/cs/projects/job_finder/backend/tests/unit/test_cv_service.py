import pytest

from app.core.enums import Role
from app.core.exceptions import ForbiddenError, NotFoundError, ValidationFailedError
from app.modules.files.service import CvService
from tests.fakes import FakeStorage


@pytest.fixture
def cv(world, tmp_path):
    return CvService(world.user_service, world.app_service, FakeStorage(tmp_path), max_size_mb=1)


async def test_upload_saves_file_and_sets_profile(world, cv, tmp_path):
    ali = await world.candidate()
    path = await cv.upload(ali.id, "resume.PDF", b"%PDF-1.4 data")
    assert path.startswith(f"cv/{ali.id}_") and path.endswith(".pdf")
    assert (tmp_path / path).read_bytes() == b"%PDF-1.4 data"
    assert (await world.user_service.get_profile(ali.id)).cv_path == path


@pytest.mark.parametrize(
    ("name", "content"),
    [
        ("virus.exe", b"x"),
        ("noext", b"x"),
        ("empty.pdf", b""),
        ("big.pdf", b"x" * (1024 * 1024 + 1)),
    ],
)
async def test_upload_rejects_bad_files(world, cv, name, content):
    ali = await world.candidate()
    with pytest.raises(ValidationFailedError):
        await cv.upload(ali.id, name, content)


async def test_owner_can_download(world, cv):
    ali = await world.candidate()
    await cv.upload(ali.id, "a.pdf", b"data")
    assert (await cv.locate(ali, ali.id)).exists()


async def test_locate_without_cv_is_not_found(world, cv):
    ali = await world.candidate()
    with pytest.raises(NotFoundError):
        await cv.locate(ali, ali.id)


async def test_employer_access_requires_application(world, cv):
    boss, _ = await world.employer_with_company()
    job = await world.open_job(boss.id)
    ali = await world.candidate()
    await cv.upload(ali.id, "a.pdf", b"data")

    with pytest.raises(ForbiddenError):
        await cv.locate(boss, ali.id)
    await world.app_service.apply(ali.id, job.id)
    assert (await cv.locate(boss, ali.id)).exists()


async def test_other_candidate_forbidden_admin_allowed(world, cv):
    ali = await world.candidate("ali")
    vali = await world.candidate("vali")
    admin = await world.auth.ensure_admin("admin", "admin12345")
    await cv.upload(ali.id, "a.pdf", b"data")
    with pytest.raises(ForbiddenError):
        await cv.locate(vali, ali.id)
    assert admin.role == Role.ADMIN
    assert (await cv.locate(admin, ali.id)).exists()
