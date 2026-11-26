from pydantic import BaseModel, ConfigDict, Field


class CompanyIn(BaseModel):
    name: str = Field(min_length=2, max_length=120)
    description: str = Field(default="", max_length=4000)
    city: str = Field(default="", max_length=80)
    website: str = Field(default="", max_length=255)


class CompanyOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: int
    owner_id: int
    name: str
    description: str
    city: str
    website: str
