-- Задание 6. Количество устройств у каждого пользователя
SELECT
    u.user_id,
    u.name,
    COUNT(d.device_id) AS device_count
FROM start_sa.users AS u
LEFT JOIN start_sa.devices AS d
    ON u.user_id = d.user_id
GROUP BY
    u.user_id,
    u.name
ORDER BY
    u.user_id ASC;
