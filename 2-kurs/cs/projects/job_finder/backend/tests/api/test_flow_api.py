from tests.api.conftest import login, register

API = "/api/v1"
JOB = {
    "title": "Python Developer",
    "description": "FastAPI backend developer kerak",
    "city": "Tashkent",
    "job_type": "remote",
    "salary_min": 800,
    "salary_max": 1500,
}


async def _setup_job(client):
    emp = await register(client, "boss", "employer")
    r = await client.put(
        f"{API}/employer/company", headers=emp, json={"name": "Acme", "city": "Tashkent"}
    )
    assert r.status_code == 200
    cats = (await client.get(f"{API}/categories", headers=emp)).json()
    r = await client.post(
        f"{API}/employer/jobs", headers=emp, json={**JOB, "category_id": cats[0]["id"]}
    )
    assert r.status_code == 201, r.text
    return emp, r.json()


async def test_full_hiring_flow(client):
    emp, job = await _setup_job(client)
    assert job["company_name"] == "Acme" and job["status"] == "open"

    cand = await register(client, "ali", "candidate")
    listing = (
        await client.get(f"{API}/jobs", headers=cand, params={"q": "python", "job_type": "remote"})
    ).json()
    assert listing["total"] == 1 and listing["items"][0]["id"] == job["id"]
    assert (await client.get(f"{API}/jobs", headers=cand, params={"q": "java"})).json()[
        "total"
    ] == 0
    assert (await client.get(f"{API}/jobs", headers=cand, params={"salary_min": 5000})).json()[
        "total"
    ] == 0

    r = await client.post(
        f"{API}/candidate/applications",
        headers=cand,
        json={"job_id": job["id"], "cover_letter": "Hi"},
    )
    assert r.status_code == 201 and r.json()["status"] == "applied"
    app_id = r.json()["id"]
    dup = await client.post(
        f"{API}/candidate/applications", headers=cand, json={"job_id": job["id"]}
    )
    assert dup.status_code == 409

    received = (
        await client.get(f"{API}/employer/jobs/{job['id']}/applications", headers=emp)
    ).json()
    assert received[0]["candidate_username"] == "ali"

    r = await client.patch(
        f"{API}/employer/applications/{app_id}/status", headers=emp, json={"status": "interview"}
    )
    assert r.json()["status"] == "interview"
    mine = (await client.get(f"{API}/candidate/applications", headers=cand)).json()
    assert mine[0]["status"] == "interview" and mine[0]["company_name"] == "Acme"


async def test_job_requires_company(client):
    emp = await register(client, "boss", "employer")
    r = await client.post(f"{API}/employer/jobs", headers=emp, json=JOB)
    assert r.status_code == 422


async def test_invalid_salary_range_422(client):
    emp, _ = await _setup_job(client)
    bad = {**JOB, "salary_min": 2000, "salary_max": 1000}
    assert (await client.post(f"{API}/employer/jobs", headers=emp, json=bad)).status_code == 422


async def test_favorites_flow(client):
    _, job = await _setup_job(client)
    cand = await register(client, "ali", "candidate")
    assert (
        await client.put(f"{API}/candidate/favorites/{job['id']}", headers=cand)
    ).status_code == 204
    favs = (await client.get(f"{API}/candidate/favorites", headers=cand)).json()
    assert [j["id"] for j in favs] == [job["id"]]
    assert (
        await client.delete(f"{API}/candidate/favorites/{job['id']}", headers=cand)
    ).status_code == 204
    assert (await client.get(f"{API}/candidate/favorites", headers=cand)).json() == []


async def test_candidate_profile_update(client):
    cand = await register(client, "ali", "candidate")
    r = await client.put(
        f"{API}/candidate/profile",
        headers=cand,
        json={
            "full_name": "Ali V",
            "city": "Tashkent",
            "about": "",
            "skills": ["Python", "python", "Dart"],
        },
    )
    assert r.status_code == 200 and r.json()["skills"] == ["Python", "Dart"]
    assert (await client.get(f"{API}/candidate/profile", headers=cand)).json()[
        "full_name"
    ] == "Ali V"


async def test_cv_upload_and_employer_access(client):
    emp, job = await _setup_job(client)
    cand = await register(client, "ali", "candidate")
    files = {"file": ("cv.pdf", b"%PDF-1.4 hello", "application/pdf")}
    r = await client.post(f"{API}/candidate/profile/cv", headers=cand, files=files)
    assert r.status_code == 200 and r.json()["cv_path"].endswith(".pdf")
    cand_id = (await client.get(f"{API}/auth/me", headers=cand)).json()["id"]

    assert (await client.get(f"{API}/files/cv/{cand_id}", headers=emp)).status_code == 403
    await client.post(f"{API}/candidate/applications", headers=cand, json={"job_id": job["id"]})
    ok = await client.get(f"{API}/files/cv/{cand_id}", headers=emp)
    assert ok.status_code == 200 and ok.content == b"%PDF-1.4 hello"

    bad = await client.post(
        f"{API}/candidate/profile/cv", headers=cand, files={"file": ("x.exe", b"x")}
    )
    assert bad.status_code == 422


async def test_admin_moderation_flow(client):
    emp, job = await _setup_job(client)
    cand = await register(client, "ali", "candidate")
    admin = await login(client, "admin", "admin12345")

    stats = (await client.get(f"{API}/admin/stats", headers=admin)).json()
    assert stats["candidates"] == 1 and stats["employers"] == 1 and stats["open_jobs"] == 1

    r = await client.patch(
        f"{API}/admin/jobs/{job['id']}/status", headers=admin, json={"status": "hidden"}
    )
    assert r.json()["status"] == "hidden"
    assert (await client.get(f"{API}/jobs/{job['id']}", headers=cand)).status_code == 404
    assert (
        await client.patch(
            f"{API}/employer/jobs/{job['id']}/status", headers=emp, json={"status": "open"}
        )
    ).status_code == 403

    users = (await client.get(f"{API}/admin/users", headers=admin, params={"search": "ali"})).json()
    ali_id = users[0]["id"]
    blocked = await client.patch(
        f"{API}/admin/users/{ali_id}/active", headers=admin, json={"is_active": False}
    )
    assert blocked.json()["is_active"] is False
    assert (
        await client.get(f"{API}/auth/me", headers=cand)
    ).status_code == 401  # bloklangan token ishlamaydi
    again = await client.post(f"{API}/auth/login", json={"username": "ali", "password": "secret1"})
    assert again.status_code == 403

    cat = await client.post(f"{API}/admin/categories", headers=admin, json={"name": "Legal"})
    assert cat.status_code == 201
    assert (
        await client.delete(f"{API}/admin/categories/{cat.json()['id']}", headers=admin)
    ).status_code == 204
    assert (await client.delete(f"{API}/admin/jobs/{job['id']}", headers=admin)).status_code == 204
