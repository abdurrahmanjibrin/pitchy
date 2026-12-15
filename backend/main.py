from datetime import datetime, timezone
from typing import Optional
from fastapi import Depends, FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from sqlalchemy.orm import Session

from database import Base, engine, get_db
from models import PracticeSessionModel, UserModel

# Create tables automatically on startup
Base.metadata.create_all(bind=engine)

app = FastAPI(
    title="PITCHY Backend REST API",
    description="Backend REST API & Database terpisah untuk aplikasi PITCHY AI Presentation Coach",
    version="1.0.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


class UserSyncSchema(BaseModel):
    id: str
    name: str


class SessionCreateSchema(BaseModel):
    id: str
    user_id: str
    title: str
    topic: Optional[str] = None
    mode: str
    challenge_type: Optional[str] = None
    challenge_id: Optional[str] = None
    challenge_prompt: Optional[str] = None
    required_words_json: Optional[str] = None
    audience_profile_json: Optional[str] = None
    preparation_seconds: int = 0
    target_duration: Optional[int] = None
    actual_duration: int
    recording_type: str = "audio"
    transcript: Optional[str] = None
    total_words: Optional[int] = None
    speaking_pace: Optional[float] = None
    filler_count: Optional[int] = None
    delivery_score: Optional[float] = None
    content_score: Optional[float] = None
    body_language_score: Optional[float] = None
    overall_score: Optional[float] = None
    evaluation_json: Optional[str] = None
    body_language_eval_json: Optional[str] = None
    created_at: Optional[str] = None


@app.get("/")
def root():
    return {
        "service": "PITCHY REST API",
        "status": "online",
        "docs": "/docs",
    }


@app.get("/health")
def health_check():
    return {"status": "ok", "timestamp": datetime.now(timezone.utc).isoformat()}


@app.post("/api/v1/users/sync")
def sync_user(payload: UserSyncSchema, db: Session = Depends(get_db)):
    user = db.query(UserModel).filter(UserModel.id == payload.id).first()
    if user:
        user.name = payload.name
        user.updated_at = datetime.now(timezone.utc)
    else:
        user = UserModel(id=payload.id, name=payload.name)
        db.add(user)
    db.commit()
    return {"status": "synced", "user_id": user.id, "name": user.name}


@app.get("/api/v1/sessions")
def get_sessions(user_id: Optional[str] = None, db: Session = Depends(get_db)):
    query = db.query(PracticeSessionModel)
    if user_id:
        query = query.filter(PracticeSessionModel.user_id == user_id)
    sessions = query.order_by(PracticeSessionModel.created_at.desc()).all()
    return {"count": len(sessions), "sessions": sessions}


@app.post("/api/v1/sessions", status_code=201)
def create_or_update_session(
    payload: SessionCreateSchema, db: Session = Depends(get_db)
):
    existing = (
        db.query(PracticeSessionModel)
        .filter(PracticeSessionModel.id == payload.id)
        .first()
    )
    created_dt = datetime.now(timezone.utc)
    if payload.created_at:
        try:
            created_dt = datetime.fromisoformat(payload.created_at)
        except ValueError:
            pass

    data = payload.model_dump(exclude={"created_at"})
    if existing:
        for k, v in data.items():
            setattr(existing, k, v)
        db.commit()
        return {"status": "updated", "id": existing.id}

    session = PracticeSessionModel(**data, created_at=created_dt)
    db.add(session)
    db.commit()
    return {"status": "created", "id": session.id}


@app.delete("/api/v1/sessions/{session_id}")
def delete_session(session_id: str, db: Session = Depends(get_db)):
    session = (
        db.query(PracticeSessionModel)
        .filter(PracticeSessionModel.id == session_id)
        .first()
    )
    if not session:
        raise HTTPException(status_code=404, detail="Session not found")
    db.delete(session)
    db.commit()
    return {"status": "deleted", "id": session_id}


@app.get("/api/v1/stats")
def get_stats(user_id: Optional[str] = None, db: Session = Depends(get_db)):
    query = db.query(PracticeSessionModel)
    if user_id:
        query = query.filter(PracticeSessionModel.user_id == user_id)
    sessions = query.all()
    total_sessions = len(sessions)
    total_duration = sum(s.actual_duration or 0 for s in sessions)
    scored = [s.overall_score for s in sessions if s.overall_score is not None]
    avg_score = round(sum(scored) / len(scored), 2) if scored else 0.0
    return {
        "total_sessions": total_sessions,
        "total_duration_seconds": total_duration,
        "average_score": avg_score,
    }
