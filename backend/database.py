from contextlib import asynccontextmanager
from fastapi import FastAPI
from sqlmodel import SQLModel, Session, create_engine

# Database configuration
SQLITE_FILE_NAME = "database.db"
SQLITE_URL = f"sqlite:///{SQLITE_FILE_NAME}"

connect_args = {"check_same_thread": False}  # Required for SQLite with threads
engine = create_engine(SQLITE_URL, connect_args=connect_args, echo=True)


# Function to create all tables
def create_db_and_tables():
    SQLModel.metadata.create_all(engine)

# Dependency to get a session
def get_session():
    with Session(engine) as session:
        yield session

# FastAPI lifespan event to initialize the database when app starts
@asynccontextmanager
async def lifespan(app: FastAPI):
    print("*******Starting up... creating database tables if they don't exist.**********")
    create_db_and_tables()
    yield
    print("*******Shutting down...**********")
