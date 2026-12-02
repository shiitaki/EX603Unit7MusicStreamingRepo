CREATE INDEX IF NOT EXISTS idx_plays_user_played_at_track
ON plays (user_id, played_at, track_id);
