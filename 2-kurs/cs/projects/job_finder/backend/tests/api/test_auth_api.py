from tests.api.conftest import login, register


async def test_register_login_me(client):
    h = await register(client, "Ali_01", "candidate")
    me = await client.get("/api/v1/auth/me", headers=h)
    assert me.status_code == 200
    assert me.json()["username"] == "ali_01" and me.json()["role"] == "candidate"
    h2 = await login(client, "ali_01", "secret1")
    assert (await client.get("/api/v1/auth/me", headers=h2)).status_code == 200


async def test_register_admin_rejected(client):
    r = await client.post(
        "/api/v1/auth/register", json={"username": "evil", "password": "secret1", "role": "admin"}
    )
    assert r.status_code == 422


async def test_duplicate_username_409(client):
    await register(client, "ali", "candidate")
    r = await client.post(
        "/api/v1/auth/register", json={"username": "ali", "password": "secret1", "role": "employer"}
    )
    assert r.status_code == 409 and r.json()["code"] == "conflict"


async def test_bad_login_401(client):
    await register(client, "ali", "candidate")
    r = await client.post("/api/v1/auth/login", json={"username": "ali", "password": "bad-pass"})
    assert r.status_code == 401


async def test_protected_without_token_401(client):
    assert (await client.get("/api/v1/jobs")).status_code == 401
    assert (
        await client.get("/api/v1/auth/me", headers={"Authorization": "Bearer junk"})
    ).status_code == 401


async def test_roles_are_enforced(client):
    cand = await register(client, "ali", "candidate")
    emp = await register(client, "boss", "employer")
    assert (await client.get("/api/v1/employer/company", headers=cand)).status_code == 403
    assert (await client.get("/api/v1/candidate/favorites", headers=emp)).status_code == 403
    assert (await client.get("/api/v1/admin/stats", headers=cand)).status_code == 403


async def test_health(client):
    assert (await client.get("/health")).json() == {"status": "ok"}
