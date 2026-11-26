from fastapi import APIRouter, Depends, Query, Response
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.database import get_session
from app.core.deps import require_candidate
from app.modules.favorites.repository import FavoriteRepository
from app.modules.favorites.service import FavoriteService
from app.modules.favorites.sql_repository import SqlFavoriteRepository
from app.modules.jobs.router import get_job_repository
from app.modules.jobs.schemas import JobOut
from app.modules.users.entity import User

router = APIRouter(prefix="/candidate/favorites", tags=["candidate"])


def get_favorite_service(
    session: AsyncSession = Depends(get_session), jobs=Depends(get_job_repository)
) -> FavoriteService:
    repo: FavoriteRepository = SqlFavoriteRepository(session)
    return FavoriteService(repo, jobs)


@router.get("", response_model=list[JobOut])
async def list_favorites(
    offset: int = Query(default=0, ge=0),
    limit: int = Query(default=20, ge=1, le=50),
    user: User = Depends(require_candidate),
    service: FavoriteService = Depends(get_favorite_service),
):
    return await service.list(user.id, offset, limit)


@router.put("/{job_id}", status_code=204)
async def add_favorite(
    job_id: int,
    user: User = Depends(require_candidate),
    service: FavoriteService = Depends(get_favorite_service),
):
    await service.add(user.id, job_id)
    return Response(status_code=204)


@router.delete("/{job_id}", status_code=204)
async def remove_favorite(
    job_id: int,
    user: User = Depends(require_candidate),
    service: FavoriteService = Depends(get_favorite_service),
):
    await service.remove(user.id, job_id)
    return Response(status_code=204)
