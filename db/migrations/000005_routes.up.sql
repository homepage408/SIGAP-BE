CREATE TABLE routes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
    mountain_id UUID NOT NULL REFERENCES mountains (id),
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL,
    description TEXT,
    distance_km NUMERIC(8, 2),
    estimated_duration_minutes INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at TIMESTAMPTZ NULL,
    UNIQUE (mountain_id, slug)
);

CREATE INDEX idx_routes_mountain_id ON routes (mountain_id);