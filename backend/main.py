from fastapi import Depends, FastAPI, HTTPException, status
from sqlmodel import Session, select
from database import get_session, lifespan
from models.coffee_item import CoffeeItem, CoffeeItemCreate, CoffeeItemPublic, CoffeeItemUpdate


app = FastAPI(root_path='/api/v1', lifespan=lifespan)

# Create a coffee item
@app.post('/coffee-items/', response_model=CoffeeItemPublic, tags=['Coffee Items'])
async def create_coffee_item(coffee_item: CoffeeItemCreate, db: Session = Depends(get_session)):
    db_item = CoffeeItem.model_validate(coffee_item)  # convert Pydantic to ORM model
    db.add(db_item)
    db.commit()
    db.refresh(db_item)
    return db_item

# Get all coffee items
@app.get('/coffee-items/', response_model=list[CoffeeItemPublic], tags=['Coffee Items'])
async def get_coffee_items(db: Session = Depends(get_session)):
    items = db.exec(select(CoffeeItem)).all()
    return items

# update coffee item by id
@app.put('/coffee-items/{item_id}/', response_model=CoffeeItemPublic, tags=['Coffee Items'])
async def update_coffee_item(item_id: int, coffee_item: CoffeeItemUpdate, db: Session = Depends(get_session)):
    db_item = db.get(CoffeeItem, item_id)
    if not db_item:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail='Coffee item not found')
    
    coffee_item_data = coffee_item.model_dump(exclude_unset=True)
    for key, value in coffee_item_data.items():
        setattr(db_item, key, value)
    
    db.add(db_item)
    db.commit()
    db.refresh(db_item)
    return db_item

# delete coffee item by id
@app.delete('/coffee-items/{item_id}/', status_code=status.HTTP_204_NO_CONTENT, tags=['Coffee Items'])
async def delete_coffee_item(item_id: int, db: Session = Depends(get_session)):
    db_item = db.get(CoffeeItem, item_id)
    if not db_item:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail='Coffee item not found')
    
    db.delete(db_item)
    db.commit()
    return




# --------------------------------update user by id---------------------------------
# @app.put('/users/{user_id}', response_model=UserRead, tags=['User'])
# async def update_user_by_id(user_id: int, user: UserUpdate, db: Session = Depends(get_session)):
#     user = db.get(UserTable, user_id)
#     if not user:
#         raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail='User not found')
#     user.username = user.name
#     user.password = Hasher.get_password_hash(user.password)
#     db.add(user)
#     db.commit()
#     db.refresh(user)
#     return user




