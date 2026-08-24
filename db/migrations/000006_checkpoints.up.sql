CREATE TABLE checkpoints (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
    route_id UUID NOT NULL REFERENCES routes (id),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(100) NOT NULL,
    sequence_number INTEGER NOT NULL,
    location GEOGRAPHY (Point, 4326) NOT NULL,
    radius_m INTEGER NOT NULL DEFAULT 50,
    elevation_m INTEGER,
    is_mandatory BOOLEAN NOT NULL DEFAULT TRUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at TIMESTAMPTZ NULL,
    UNIQUE (route_id, code),
    UNIQUE (route_id, sequence_number)
);

CREATE INDEX idx_checkpoints_route_id ON checkpoints (route_id);

CREATE INDEX idx_checkpoints_location ON checkpoints USING GIST (location);