package requestgo

type RegisterUser struct {
	Username    string `json:"username" validate:"required,min=3"`
	Email       string `json:"email" validate:"required,email"`
	Password    string `json:"password" validate:"required,min=6"`
	FullName    string `json:"full_name" validate:"required,min=3"`
	PhoneNumber string `json:"phone_number"`
}
