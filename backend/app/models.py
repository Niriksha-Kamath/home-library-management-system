from pydantic import BaseModel
from typing import Optional

class Book(BaseModel):
    title: str
    author: str
    genre: str
    published_year: Optional[int] = None
