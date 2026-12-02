-- Baseline index from starting script
CREATE INDEX IF NOT EXISTS idx_plays_played_at
ON plays (played_at);

-- Report A & Bonus Report C composite covering index
CREATE INDEX IF NOT EXISTS idx_plays_user_played_at_track
ON plays (user_id, played_at, track_id);

-- Report B expression/composite index for DATE(played_at) filtering
CREATE INDEX IF NOT EXISTS idx_plays_date_played_at_user_dur
ON plays (DATE(played_at), user_id, play_duration_seconds);

-- Refresh planner statistics after index creation
ANALYZE plays;
