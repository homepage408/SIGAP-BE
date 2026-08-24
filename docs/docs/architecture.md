# SIGAP Backend Architecture
Stack: Go, Gin, PostgreSQL, PostGIS, sqlc.
Flow: Handler → Usecase → Repository → PostgreSQL/PostGIS.
Core domain: users, devices, sessions, groups, trips, manifests, checkpoints, check-ins, emergencies.
Offline principle: mobile creates check-in events locally and syncs later.
Sync principle: `event_id` is the idempotency key; immutable events cannot be duplicated or silently overwritten.
Future P2P/SAR features must not become MVP dependencies.
