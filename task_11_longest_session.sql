-- Задание 11. Пользователь с самой длительной активной сессией
SELECT
    u.user_id,
    u.name,
    s.token,
    (s.expires_at - s.issued_at) AS session_duration
FROM start_sa.users AS u
JOIN start_sa.sessions AS s
    ON u.user_id = s.user_id
WHERE s.expires_at > NOW()
ORDER BY session_duration DESC
LIMIT 1;
