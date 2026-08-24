package http

import (
	"context"

	"github.com/gin-gonic/gin"
	"github.com/homepage408/SIGAP-BE/di"
)

func NewRouter(ctx context.Context, app *di.App) *gin.Engine {
	r := app.Router

	api := r.Group("/api/v1")
	// {
	// 	api.GET()
	// }

	auth := api.Group("/auth")
	{
		auth.POST("register")
	}

	// health
	r.GET("/health", func(c *gin.Context) { c.JSON(200, gin.H{"status": "ok"}) })
	return r
}
