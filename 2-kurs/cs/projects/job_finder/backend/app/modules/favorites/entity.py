from dataclasses import dataclass


@dataclass(slots=True)
class Favorite:
    user_id: int
    job_id: int
