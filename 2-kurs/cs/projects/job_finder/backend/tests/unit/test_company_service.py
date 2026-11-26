import pytest

from app.core.exceptions import NotFoundError


async def test_get_mine_without_company(world):
    with pytest.raises(NotFoundError):
        await world.company_service.get_mine(1)


async def test_upsert_creates_then_updates_same_company(world):
    user, company = await world.employer_with_company()
    updated = await world.company_service.upsert(
        user.id, name=" New name ", description="d", city="Samarkand", website="https://x.uz"
    )
    assert updated.id == company.id
    assert updated.name == "New name"
    assert len(world.companies.items) == 1
