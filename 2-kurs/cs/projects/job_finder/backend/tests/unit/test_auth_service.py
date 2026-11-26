import pytest

from app.core.enums import Role
from app.core.exceptions import (
    ConflictError,
    ForbiddenError,
    UnauthorizedError,
    ValidationFailedError,
)


async def test_register_candidate_creates_profile(world):
    user, token = await world.auth.register("Ali", "secret1", Role.CANDIDATE)
    assert user.username == "ali"  # kichik harfga o'tkaziladi
    assert user.role == Role.CANDIDATE
    assert token
    assert user.id in world.users.profiles
    assert user.password_hash != "secret1"


async def test_register_employer_has_no_candidate_profile(world):
    user, _ = await world.auth.register("boss", "secret1", Role.EMPLOYER)
    assert user.id not in world.users.profiles


async def test_cannot_register_as_admin(world):
    with pytest.raises(ForbiddenError):
        await world.auth.register("hacker", "secret1", Role.ADMIN)


async def test_duplicate_username_conflict(world):
    await world.auth.register("ali", "secret1", Role.CANDIDATE)
    with pytest.raises(ConflictError):
        await world.auth.register("ALI", "secret2", Role.EMPLOYER)


@pytest.mark.parametrize(("username", "password"), [("ab", "secret1"), ("alice", "123")])
async def test_short_credentials_rejected(world, username, password):
    with pytest.raises(ValidationFailedError):
        await world.auth.register(username, password, Role.CANDIDATE)


async def test_login_success_and_case_insensitive(world):
    await world.auth.register("ali", "secret1", Role.CANDIDATE)
    user, token = await world.auth.login("  ALI ", "secret1")
    assert user.username == "ali" and token


async def test_login_wrong_password(world):
    await world.auth.register("ali", "secret1", Role.CANDIDATE)
    with pytest.raises(UnauthorizedError):
        await world.auth.login("ali", "wrong-pass")


async def test_login_unknown_user(world):
    with pytest.raises(UnauthorizedError):
        await world.auth.login("ghost", "secret1")


async def test_blocked_user_cannot_login(world):
    user, _ = await world.auth.register("ali", "secret1", Role.CANDIDATE)
    await world.users.set_active(user.id, False)
    with pytest.raises(ForbiddenError):
        await world.auth.login("ali", "secret1")


async def test_ensure_admin_is_idempotent(world):
    first = await world.auth.ensure_admin("admin", "admin12345")
    second = await world.auth.ensure_admin("admin", "other-pass")
    assert first.id == second.id
    assert first.role == Role.ADMIN
    assert await world.users.count(Role.ADMIN) == 1
