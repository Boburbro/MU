from sqlalchemy import delete, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.modules.favorites.model import FavoriteModel
from app.modules.favorites.repository import FavoriteRepository


class SqlFavoriteRepository(FavoriteRepository):
    def __init__(self, session: AsyncSession) -> None:
        self._s = session

    async def add(self, user_id: int, job_id: int) -> None:
        if not await self.exists(user_id, job_id):
            self._s.add(FavoriteModel(user_id=user_id, job_id=job_id))
            await self._s.flush()

    async def remove(self, user_id: int, job_id: int) -> None:
        await self._s.execute(
            delete(FavoriteModel).where(
                FavoriteModel.user_id == user_id, FavoriteModel.job_id == job_id
            )
        )

    async def exists(self, user_id: int, job_id: int) -> bool:
        return await self._s.get(FavoriteModel, (user_id, job_id)) is not None

    async def list_job_ids(self, user_id: int, offset: int, limit: int) -> list[int]:
        stmt = (
            select(FavoriteModel.job_id)
            .where(FavoriteModel.user_id == user_id)
            .order_by(FavoriteModel.created_at.desc())
            .offset(offset)
            .limit(limit)
        )
        return list((await self._s.execute(stmt)).scalars())
