package repository

import (
	"context"

	"github.com/homepage408/SIGAP-BE/internal/infrastructure/postgres/sqlc"
)

type AuthRepoInterface interface {
	GetUserByEmail(ctx context.Context, email string) (sqlc.GetUserByEmailRow, error)
}

type AuthRepository struct {
	queries *sqlc.Queries
}

func NewAuthRepository(queries *sqlc.Queries) AuthRepoInterface {
	return &AuthRepository{queries: queries}
}

func (r *AuthRepository) GetUserByEmail(ctx context.Context, email string) (sqlc.GetUserByEmailRow, error) {
	return r.queries.GetUserByEmail(ctx, email)
}
