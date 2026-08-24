CREATE TABLE checkins (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
    hike_id UUID NOT NULL REFERENCES hikes (id) ON DELETE CASCADE,
    participant_id UUID NOT NULL REFERENCES hike_participants (id) ON DELETE CASCADE,
    checkpoint_id UUID NOT NULL REFERENCES checkpoints (id),
    checkin_code VARCHAR(255) NOT NULL,
    location GEOGRAPHY (Point, 4326) NOT NULL,
    accuracy_m NUMERIC(8, 2),
    altitude_m NUMERIC(8, 2),
    checked_in_at TIMESTAMPTZ NOT NULL,
    device_id VARCHAR(255),
    is_valid BOOLEAN NOT NULL DEFAULT TRUE,
    validation_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    validation_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (participant_id, checkpoint_id)
);

CREATE INDEX idx_checkins_hike_id ON checkins (hike_id);

CREATE INDEX idx_checkins_participant_id ON checkins (participant_id);

CREATE INDEX idx_checkins_checkpoint_id ON checkins (checkpoint_id);

CREATE INDEX idx_checkins_location ON checkins USING GIST (location);

CREATE INDEX idx_checkins_checked_in_at ON checkins (checked_in_at);