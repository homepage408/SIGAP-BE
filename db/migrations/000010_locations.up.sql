CREATE TABLE locations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
    hike_id UUID NOT NULL REFERENCES hikes (id) ON DELETE CASCADE,
    participant_id UUID NOT NULL REFERENCES hike_participants (id) ON DELETE CASCADE,
    location GEOGRAPHY (Point, 4326) NOT NULL,
    accuracy_m NUMERIC(8, 2),
    altitude_m NUMERIC(8, 2),
    speed_mps NUMERIC(8, 2),
    heading_deg NUMERIC(6, 2),
    recorded_at TIMESTAMPTZ NOT NULL,
    device_id VARCHAR(255),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
);

CREATE INDEX idx_locations_participant_recorded ON locations (
    participant_id,
    recorded_at DESC
);

CREATE INDEX idx_locations_hike_recorded ON locations (hike_id, recorded_at DESC);

CREATE INDEX idx_locations_location ON locations USING GIST (location);