package http

import (
	"context"

	"github.com/gin-gonic/gin"
	"github.com/homepage408/SIGAP-BE/di"
)

func NewRouter(ctx context.Context, app *di.App) *gin.Engine {
	r := app.Router

	// api := r.Group("/api")
	// {
	// 	api.GET()
	// }

	// health
	r.GET("/health", func(c *gin.Context) { c.JSON(200, gin.H{"status": "ok"}) })
	return r
}
