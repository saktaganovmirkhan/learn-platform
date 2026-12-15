from fastapi import FastAPI

app = FastAPI(title="Learn Platform API")

@app.get("/health")
def health():
    return {"status": "ok"}