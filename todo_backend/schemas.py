from pydantic import BaseModel
from datetime import datetime

class TodoCreate(BaseModel):

    title: str
    description: str


class TodoResponse(TodoCreate):

    id: int

    is_completed: bool

    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True