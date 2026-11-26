import pytest

from app.core.exceptions import NotFoundError


async def test_get_profile_defaults_when_missing(world):
    profile = await world.user_service.get_profile(99)
    assert profile.user_id == 99 and profile.skills == []


async def test_update_profile_cleans_skills(world):
    user = await world.candidate()
    profile = await world.user_service.update_profile(
        user.id,
        full_name="  Ali Valiyev ",
        city=" Tashkent",
        about="",
        skills=["Python", " python ", "", "FastAPI"],
    )
    assert profile.full_name == "Ali Valiyev"
    assert profile.city == "Tashkent"
    assert profile.skills == ["Python", "FastAPI"]


async def test_set_cv_keeps_other_fields(world):
    user = await world.candidate()
    await world.user_service.update_profile(user.id, full_name="Ali", city="", about="", skills=[])
    profile = await world.user_service.set_cv(user.id, "cv/a.pdf")
    assert profile.cv_path == "cv/a.pdf" and profile.full_name == "Ali"


async def test_get_unknown_user_raises(world):
    with pytest.raises(NotFoundError):
        await world.user_service.get(404)
