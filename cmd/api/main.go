package main

import (
	"context"
	"fmt"
	"log"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/gin-gonic/gin"
	"github.com/homepage408/SIGAP-BE/config"
	"github.com/homepage408/SIGAP-BE/di"
	delivery "github.com/homepage408/SIGAP-BE/internal/delivery/http"
	"github.com/joho/godotenv"
)

func main() {

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()

	err := godotenv.Load()
	if err != nil {
		log.Fatal("Error loading .env file")
	}

	cfg, err := config.Load()
	if err != nil {
		log.Fatalf("failed to load config: %v", err)
	}

	app, cleanup, err := di.New(ctx, cfg)
	if err != nil {
		log.Fatalf("failed to initialize app: %v", err)
	}
	defer cleanup()

	router := delivery.NewRouter(ctx, app)

	srv := NewHTTPServer(router, cfg.Server.Port)
	serverErr := make(chan error, 1)

	go func() {
		log.Printf("HTTP server listening on :%d", cfg.Server.Port)

		if err := srv.Start(); err != nil {
			serverErr <- err
		}

	}()

	<-ctx.Done()
	shutDownCtx, shutdownCancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer shutdownCancel()
	if err := srv.Stop(shutDownCtx); err != nil {
		log.Printf("gracefull shutdown err : %v", err)
	}

}

type httpServer struct {
	server *http.Server
}

func NewHTTPServer(engine *gin.Engine, port int) *httpServer {
	return &httpServer{
		server: &http.Server{
			Addr:    fmt.Sprintf(":%d", port),
			Handler: engine,

			// Optional tetapi bagus untuk production.
			ReadTimeout:  15 * time.Second,
			WriteTimeout: 15 * time.Second,
			IdleTimeout:  60 * time.Second,
		},
	}
}

func (s *httpServer) Start() error {
	// addr := fmt.Sprintf(":%d", port)
	err := s.server.ListenAndServe()
	if err == nil {
		return nil
	}

	return err
}

func (s *httpServer) Stop(ctx context.Context) error {
	return s.server.Shutdown(ctx)
}
