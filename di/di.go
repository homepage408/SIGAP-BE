package di

import (
	"context"
	"fmt"

	"github.com/gin-gonic/gin"
	"github.com/homepage408/SIGAP-BE/config"
	"github.com/homepage408/SIGAP-BE/internal/infrastructure/postgres"
	"github.com/jackc/pgx/v5/pgxpool"
)

// dependency inject
type App struct {
	Cfg    *config.Config
	DB     *pgxpool.Pool
	Router *gin.Engine
}

func New(ctx context.Context, cfg *config.Config) (*App, func(), error) {

	dbPool, err := postgres.InitDatabase(ctx, cfg)
	if err != nil {
		return nil, nil, fmt.Errorf("pgxpool: %w", err)
	}

	// redis
	//rabbitMq
	// logger

	// router
	router := gin.New()

	app := App{
		Cfg:    cfg,
		DB:     dbPool,
		Router: router,
	}

	cleanup := func() {
		dbPool.Close()
	}

	return &app, cleanup, nil
}
