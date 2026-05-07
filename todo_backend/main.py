from fastapi import FastAPI, Depends
from fastapi.middleware.cors import CORSMiddleware

from sqlalchemy.orm import Session

from database import (
    SessionLocal,
    engine,
    Base
)

from models import Todo

from schemas import (
    TodoCreate,
    TodoResponse
)

# Create tables
Base.metadata.create_all(bind=engine)

app = FastAPI()

# CORS
app.add_middleware(

    CORSMiddleware,

    allow_origins=["*"],

    allow_credentials=True,

    allow_methods=["*"],

    allow_headers=["*"],
)

# Database Dependency
def get_db():

    db = SessionLocal()

    try:
        yield db

    finally:
        db.close()

# Home Route
@app.get("/")
def home():

    return {
        "message": "Todo API Running"
    }

# Create Todo
@app.post(
    "/todos",
    response_model=TodoResponse
)

def create_todo(
    todo: TodoCreate,
    db: Session = Depends(get_db)
):

    new_todo = Todo(
        title=todo.title,
        description=todo.description
    )

    db.add(new_todo)

    db.commit()

    db.refresh(new_todo)

    return new_todo

# Get Todos
@app.get(
    "/todos",
    response_model=list[TodoResponse]
)

def get_todos(
    db: Session = Depends(get_db)
):

    return db.query(Todo).all()

# Delete Todo
@app.delete("/todos/{todo_id}")

def delete_todo(
    todo_id: int,
    db: Session = Depends(get_db)
):

    todo = db.query(Todo).filter(
        Todo.id == todo_id
    ).first()

    if todo:

        db.delete(todo)

        db.commit()

        return {
            "message": "Todo deleted"
        }

    return {
        "message": "Todo not found"
    }

# Toggle Complete
@app.put("/todos/{todo_id}/toggle")

def toggle_todo(
    todo_id: int,
    db: Session = Depends(get_db)
):

    todo = db.query(Todo).filter(
        Todo.id == todo_id
    ).first()

    if todo:

        todo.is_completed = (
            not todo.is_completed
        )

        db.commit()

        return {
            "message": "Updated",
            "is_completed": todo.is_completed
        }

    return {
        "message": "Todo not found"
    }

# Update Todo
@app.put("/todos/{todo_id}")

def update_todo(
    todo_id: int,
    todo: TodoCreate,
    db: Session = Depends(get_db)
):

    existing_todo = db.query(Todo).filter(
        Todo.id == todo_id
    ).first()

    if existing_todo:

        existing_todo.title = todo.title

        existing_todo.description = (
            todo.description
        )

        db.commit()

        return {
            "message": "Todo updated"
        }

    return {
        "message": "Todo not found"
    }