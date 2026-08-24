package handler

import (
	"github.com/gin-gonic/gin"
	"github.com/homepage408/SIGAP-BE/internal/usecase"
)

type AuthHandlerInterface interface {
	RegisterUser(c *gin.Context)
}

type AuthHandler struct {
	usecase *usecase.AuthUsecase
}

func NewAuthHandler(usecase *usecase.AuthUsecase) AuthHandlerInterface {
	return &AuthHandler{usecase: usecase}
}

func (h *AuthHandler) RegisterUser(c *gin.Context) {}
