package usecase

import "github.com/homepage408/SIGAP-BE/internal/repository"

type AuthUsecaseInterface interface {
	RegisterUser()
}

type AuthUsecase struct {
	repository *repository.AuthRepository
}

func NewAuthUsecase(repo *repository.AuthRepository) AuthUsecaseInterface {
	return &AuthUsecase{repository: repo}
}

func (u *AuthUsecase) RegisterUser() {}
