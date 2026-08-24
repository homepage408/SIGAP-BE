CREATE TABLE hike_participants (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
    hike_id UUID NOT NULL REFERENCES hikes (id) ON DELETE CASCADE,
    user_id UUID REFERENCES users (id),
    participant_code VARCHAR(100) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(30),
    is_leader BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at TIMESTAMPTZ NULL,
    UNIQUE (hike_id, participant_code)
);

CREATE INDEX idx_hike_participants_hike_id ON hike_participants (hike_id);