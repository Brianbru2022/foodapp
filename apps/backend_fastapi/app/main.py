from fastapi import FastAPI

from app.api.routes.analyze import router as analyze_router
from app.api.routes.health import router as health_router
from app.api.routes.score import router as score_router
from app.core.logging import configure_logging
from app.core.settings import get_settings

configure_logging()
settings = get_settings()
app = FastAPI(title=settings.app_name)
app.include_router(health_router)
app.include_router(analyze_router)
app.include_router(score_router)
