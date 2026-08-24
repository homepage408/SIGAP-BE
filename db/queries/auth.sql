-- name: GetUserByEmail :one
select u.id, u.role_id, u.username, u.email, u.password_hash, u.full_name, u.phone_number
from users as u
where
    u.email = $1
limit 1;

