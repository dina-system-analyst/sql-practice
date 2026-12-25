-- Задание 10. Роль с наибольшим количеством прав доступа
SELECT
    r.role_name,
    COUNT(rp.permission_id) AS permission_count
FROM start_sa.roles AS r
JOIN start_sa.role_permissions AS rp
    ON r.role_id = rp.role_id
GROUP BY
    r.role_id,
    r.role_name
ORDER BY
    permission_count DESC
LIMIT 1;
