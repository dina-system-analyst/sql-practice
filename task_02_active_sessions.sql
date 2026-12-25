-- Задание 2. Пользователи с активными сессиями
SELECT
    u.user_id,
    u.name,
    u.email
FROM start_sa.users AS u
WHERE EXISTS (
    SELECT 1
    FROM start_sa.sessions AS s
    WHERE s.user_id = u.user_id
      AND s.expires_at > NOW()
)
ORDER BY u.user_id ASC;
