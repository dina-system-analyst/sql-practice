-- Задание 1. Выборка активных пользователей
SELECT
    name,
    email,
    created_at
FROM start_sa.users
WHERE status = 'active'
ORDER BY name ASC;
