from fastapi import FastAPI, Depends
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session
from app.database import engine, get_db
from app.models import Base
from app.routers import auth, users, categories, products, posts, orders
from app.config import settings

# Create database tables
Base.metadata.create_all(bind=engine)

app = FastAPI(
    title=settings.API_TITLE,
    description=settings.API_DESCRIPTION,
    version=settings.API_VERSION,
)

# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.ALLOWED_ORIGINS,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include routers
app.include_router(auth.router)
app.include_router(users.router)
app.include_router(categories.router)
app.include_router(products.router)
app.include_router(posts.router)
app.include_router(orders.router)

@app.get("/")
def read_root():
    return {
        "message": "Welcome to Python REST API with JWT Authentication",
        "version": "1.0.0",
        "docs": "/docs",
        "features": [
            "JWT Authentication with configurable expiry",
            "4 CRUD objects: Users, Categories, Products, Posts, Orders",
            "MySQL database with SQLAlchemy ORM",
            "Docker support",
            "FastAPI with automatic API documentation"
        ]
    }

@app.get("/health")
def health_check(db: Session = Depends(get_db)):
    try:
        # Test database connection
        from sqlalchemy import text
        db.execute(text("SELECT 1"))
        return {"status": "healthy", "database": "connected"}
    except Exception as e:
        return {"status": "unhealthy", "database": "disconnected", "error": str(e)}
