import asyncio

from alembic import context
from sqlalchemy.ext.asyncio import create_async_engine

from app.core.config import get_settings
from app.core.database import Base
from app.modules.applications.model import ApplicationModel  # noqa: F401
from app.modules.companies.model import CompanyModel  # noqa: F401
from app.modules.favorites.model import FavoriteModel  # noqa: F401
from app.modules.jobs.model import CategoryModel, JobModel  # noqa: F401
from app.modules.users.model import CandidateProfileModel, UserModel  # noqa: F401

target_metadata = Base.metadata


def _run(connection) -> None:
    context.configure(connection=connection, target_metadata=target_metadata, compare_type=True)
    with context.begin_transaction():
        context.run_migrations()


async def _run_online() -> None:
    engine = create_async_engine(get_settings().database_url)
    async with engine.connect() as connection:
        await connection.run_sync(_run)
    await engine.dispose()


if context.is_offline_mode():
    context.configure(
        url=get_settings().database_url, target_metadata=target_metadata, literal_binds=True
    )
    with context.begin_transaction():
        context.run_migrations()
else:
    asyncio.run(_run_online())
