ifneq (,$(wildcard .env))
include .env
endif

run:
	go run cmd/api/main.go

build:
	go build -o bin/api cmd/api/main.go

test:
	go test ./...

sqlc:
	sqlc generate

migrate-up:
	migrate -path $(MIGRATION_PATH) -database "$(DATABASE_DSN)" up

migrate-down:
	migrate -path $(MIGRATION_PATH) -database "$(DATABASE_DSN)" down