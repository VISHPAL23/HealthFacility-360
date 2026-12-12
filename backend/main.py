
# HealthFacility 360
# Backend API
# Framework: FastAPI

from fastapi import FastAPI

app = FastAPI(
    title="HealthFacility 360 API",
    description="Healthcare Quality and Operational Improvement Platform",
    version="0.1.0"
)


@app.get("/")
def home():
    return {
        "application": "HealthFacility 360",
        "status": "running",
        "version": "0.1.0"
    }


@app.get("/health")
def health_check():
    return {
        "status": "healthy",
        "service": "HealthFacility 360 API"
    }
