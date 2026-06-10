from fastapi import FastAPI
from app.routes import books

app = FastAPI()

app.include_router(books.router)

@app.get("/")
def home():
    return {"message": "Library API running"}
