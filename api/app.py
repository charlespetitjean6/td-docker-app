from fastapi import FastAPI
from db import get_items

app = FastAPI()


@app.get("/status")
def status():
    return {"message": "OK"}


@app.get("/items")
def items():
    return get_items()
