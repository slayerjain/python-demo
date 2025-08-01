from fastapi import APIRouter, Depends, HTTPException, status, Query
from sqlalchemy.orm import Session
from typing import List, Optional
from app.database import get_db
from app import crud, schemas
from app.auth import get_current_active_user

router = APIRouter(prefix="/posts", tags=["posts"])

@router.get("/", response_model=List[schemas.Post])
def read_posts(
    skip: int = 0,
    limit: int = 100,
    author_id: Optional[int] = Query(None, description="Filter by author ID"),
    db: Session = Depends(get_db)
):
    posts = crud.get_posts(db, skip=skip, limit=limit, author_id=author_id)
    return posts

@router.get("/my-posts", response_model=List[schemas.Post])
def read_my_posts(
    skip: int = 0,
    limit: int = 100,
    db: Session = Depends(get_db),
    current_user: schemas.User = Depends(get_current_active_user)
):
    posts = crud.get_posts(db, skip=skip, limit=limit, author_id=current_user.id)
    return posts

@router.get("/{post_id}", response_model=schemas.Post)
def read_post(post_id: int, db: Session = Depends(get_db)):
    db_post = crud.get_post(db, post_id=post_id)
    if db_post is None:
        raise HTTPException(status_code=404, detail="Post not found")
    return db_post

@router.post("/", response_model=schemas.Post, status_code=status.HTTP_201_CREATED)
def create_post(
    post: schemas.PostCreate,
    db: Session = Depends(get_db),
    current_user: schemas.User = Depends(get_current_active_user)
):
    return crud.create_post(db=db, post=post, author_id=current_user.id)

@router.put("/{post_id}", response_model=schemas.Post)
def update_post(
    post_id: int,
    post_update: schemas.PostUpdate,
    db: Session = Depends(get_db),
    current_user: schemas.User = Depends(get_current_active_user)
):
    db_post = crud.update_post(db, post_id=post_id, post_update=post_update, author_id=current_user.id)
    if db_post is None:
        raise HTTPException(status_code=404, detail="Post not found or you don't have permission to update it")
    return db_post

@router.delete("/{post_id}")
def delete_post(
    post_id: int,
    db: Session = Depends(get_db),
    current_user: schemas.User = Depends(get_current_active_user)
):
    success = crud.delete_post(db, post_id=post_id, author_id=current_user.id)
    if not success:
        raise HTTPException(status_code=404, detail="Post not found or you don't have permission to delete it")
    return {"message": "Post deleted successfully"}
