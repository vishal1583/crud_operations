from typing import Optional
from sqlmodel import Field, SQLModel

class CoffeeItemBase(SQLModel):
    name: str 
    description: Optional[str]
    price: float
    available: bool = Field(default=True)

class CoffeeItem(CoffeeItemBase, table=True):
    id: Optional[int] = Field(default=None, primary_key=True)

class CoffeeItemPublic(CoffeeItemBase): # to client
    id: int

class CoffeeItemCreate(CoffeeItemBase): # from client
    pass

class CoffeeItemUpdate(SQLModel): 
    name: Optional[str] = None
    description: Optional[str] = None
    price: Optional[float] = None
    available: Optional[bool] = None
