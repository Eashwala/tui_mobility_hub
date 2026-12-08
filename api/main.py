from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles

from data import connections, cities

app = FastAPI(
    title="TUI Mobility Hub API",
    version="1.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.mount(
    "/assets",
    StaticFiles(directory="assets"),
    name="assets"
)

@app.get("/health")
def health():
    return {"status": "healthy"}

@app.get("/connections")
def get_connections():
    return connections

@app.get("/cities")
def get_cities():
    return cities