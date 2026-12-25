-- Задание 7. Пользователи, которые заходили более чем с одного устройства
SELECT
    u.user_id,
    u.name
FROM start_sa.users AS u
JOIN start_sa.devices AS d
    ON u.user_id = d.user_id
GROUP BY
    u.user_id,
    u.name
HAVING COUNT(DISTINCT d.device_id) > 1
ORDER BY
    u.user_id ASC;
