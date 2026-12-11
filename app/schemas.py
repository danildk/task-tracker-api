from pydantic import BaseModel, Field
from datetime import datetime
from typing import Optional

class TaskBase(BaseModel):
    title: str = Field(..., min_length=3, max_length=100, examples=["Deploy Loki"])
    description: Optional[str] = Field(None, max_length=500)
    status: str = Field(default="pending", examples=["pending", "done"])

class TaskCreate(TaskBase):
    pass

class TaskUpdate(TaskBase):
    title: Optional[str] = Field(None, min_length=3, max_length=100)

class TaskResponse(TaskBase):
    id: int
    created_at: datetime
    class Config:
        from_attributes = True
