-- Задание 8. Последняя активность на каждом устройстве
SELECT
    device_id,
    MAX(last_active) AS last_seen
FROM start_sa.devices
GROUP BY device_id
ORDER BY device_id ASC;
