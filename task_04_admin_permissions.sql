-- Задание 4. Действия, разрешённые роли admin
SELECT
    p.resource,
    p.action
FROM start_sa.roles AS r
JOIN start_sa.role_permissions AS rp
    ON r.role_id = rp.role_id
JOIN start_sa.permissions AS p
    ON rp.permission_id = p.permission_id
WHERE r.role_name = 'admin'
ORDER BY p.resource, p.action;
