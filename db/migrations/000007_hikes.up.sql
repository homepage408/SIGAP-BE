CREATE TABLE hikes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
    route_id UUID NOT NULL REFERENCES routes (id),
    registration_code VARCHAR(100) NOT NULL UNIQUE,
    leader_name VARCHAR(255) NOT NULL,
    leader_phone VARCHAR(30),
    planned_start_at TIMESTAMPTZ,
    planned_end_at TIMESTAMPTZ,
    actual_start_at TIMESTAMPTZ,
    actual_end_at TIMESTAMPTZ,
    status VARCHAR(30) NOT NULL DEFAULT 'registered',
    created_by UUID REFERENCES users (id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at TIMESTAMPTZ NULL,
    CONSTRAINT hikes_status_check CHECK (
        status IN (
            'registered',
            'active',
            'completed',
            'cancelled',
            'overdue'
        )
    )
);

CREATE INDEX idx_hikes_route_id ON hikes (route_id);

CREATE INDEX idx_hikes_status ON hikes (status);

CREATE INDEX idx_hikes_created_by ON hikes (created_by);