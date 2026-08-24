package postgres

import (
	"context"
	"fmt"

	"github.com/homepage408/SIGAP-BE/config"
	"github.com/jackc/pgx/v5/pgxpool"
)

func InitDatabase(ctx context.Context, cfg *config.Config) (*pgxpool.Pool, error) {
	fmt.Println("DSN => ", cfg.Database.DSN)
	dbpool, err := pgxpool.New(ctx, cfg.Database.DSN)
	if err != nil {
		// fmt.Println("DB ", dbpool)
		return nil, fmt.Errorf("pgxpool: %w", err)
	}

	if err := dbpool.Ping(ctx); err != nil {
		dbpool.Close()
		return nil, fmt.Errorf("postgres ping: %w", err)
	}

	return dbpool, nil
}
