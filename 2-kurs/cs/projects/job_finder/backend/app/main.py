from contextlib import asynccontextmanager

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.core.config import get_settings
from app.core.database import get_session_factory
from app.core.exceptions import register_exception_handlers
from app.core.seed import seed_categories
from app.modules.admin.router import router as admin_router
from app.modules.applications.router import candidate_router as candidate_applications_router
from app.modules.applications.router import employer_router as employer_applications_router
from app.modules.auth.router import router as auth_router
from app.modules.auth.service import AuthService
from app.modules.companies.router import router as companies_router
from app.modules.favorites.router import router as favorites_router
from app.modules.files.router import router as files_router
from app.modules.jobs.router import employer_router as employer_jobs_router
from app.modules.jobs.router import public_router as jobs_router
from app.modules.jobs.sql_repository import SqlCategoryRepository
from app.modules.users.router import router as profile_router
from app.modules.users.sql_repository import SqlUserRepository

API_PREFIX = "/api/v1"


@asynccontextmanager
async def lifespan(_: FastAPI):
    settings = get_settings()
    async with get_session_factory()() as session:
        await AuthService(SqlUserRepository(session)).ensure_admin(
            settings.admin_username, settings.admin_password
        )
        await seed_categories(SqlCategoryRepository(session))
        await session.commit()
    yield


def create_app() -> FastAPI:
    app = FastAPI(title="Job Finder API", version="1.0.0", lifespan=lifespan)
    app.add_middleware(
        CORSMiddleware,
        allow_origins=get_settings().cors_origins,
        allow_methods=["*"],
        allow_headers=["*"],
    )
    register_exception_handlers(app)
    for router in (
        auth_router,
        profile_router,
        files_router,
        companies_router,
        jobs_router,
        employer_jobs_router,
        candidate_applications_router,
        employer_applications_router,
        favorites_router,
        admin_router,
    ):
        app.include_router(router, prefix=API_PREFIX)

    @app.get("/health")
    async def health() -> dict[str, str]:
        return {"status": "ok"}

    return app


app = create_app()
