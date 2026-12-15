from datetime import datetime, timezone
from sqlalchemy import Column, DateTime, Float, Integer, String, Text
from database import Base


class UserModel(Base):
    __tablename__ = "users"

    id = Column(String, primary_key=True, index=True)
    name = Column(String, nullable=False)
    created_at = Column(DateTime, default=lambda: datetime.now(timezone.utc))
    updated_at = Column(
        DateTime,
        default=lambda: datetime.now(timezone.utc),
        onupdate=lambda: datetime.now(timezone.utc),
    )


class PracticeSessionModel(Base):
    __tablename__ = "practice_sessions"

    id = Column(String, primary_key=True, index=True)
    user_id = Column(String, index=True, nullable=False)
    title = Column(String, nullable=False)
    topic = Column(String, nullable=True)
    mode = Column(String, nullable=False)
    challenge_type = Column(String, nullable=True)
    challenge_id = Column(String, nullable=True)
    challenge_prompt = Column(Text, nullable=True)
    required_words_json = Column(Text, nullable=True)
    audience_profile_json = Column(Text, nullable=True)
    preparation_seconds = Column(Integer, default=0)
    target_duration = Column(Integer, nullable=True)
    actual_duration = Column(Integer, nullable=False)
    recording_type = Column(String, default="audio")
    transcript = Column(Text, nullable=True)
    total_words = Column(Integer, nullable=True)
    speaking_pace = Column(Float, nullable=True)
    filler_count = Column(Integer, nullable=True)
    delivery_score = Column(Float, nullable=True)
    content_score = Column(Float, nullable=True)
    body_language_score = Column(Float, nullable=True)
    overall_score = Column(Float, nullable=True)
    evaluation_json = Column(Text, nullable=True)
    body_language_eval_json = Column(Text, nullable=True)
    created_at = Column(DateTime, default=lambda: datetime.now(timezone.utc))
