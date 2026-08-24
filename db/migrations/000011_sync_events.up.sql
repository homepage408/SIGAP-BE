CREATE TABLE sync_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
    device_id VARCHAR(255) NOT NULL,
    event_id UUID NOT NULL UNIQUE,
    event_type VARCHAR(50) NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    entity_id UUID NOT NULL,
    payload JSONB NOT NULL,
    occurred_at TIMESTAMPTZ NOT NULL,
    synced_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_sync_events_device_id ON sync_events (device_id);

CREATE INDEX idx_sync_events_entity ON sync_events (entity_type, entity_id);

CREATE INDEX idx_sync_events_occurred_at ON sync_events (occurred_at);