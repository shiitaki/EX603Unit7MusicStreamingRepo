CREATE INDEX IF NOT EXISTS idx_plays_date_played_at_user_dur
ON plays (DATE(played_at), user_id, play_duration_seconds);
