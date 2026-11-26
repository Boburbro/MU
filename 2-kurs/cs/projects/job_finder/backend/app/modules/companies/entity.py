from dataclasses import dataclass


@dataclass(slots=True)
class Company:
    owner_id: int
    name: str
    description: str = ""
    city: str = ""
    website: str = ""
    id: int | None = None
