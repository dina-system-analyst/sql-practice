-- Задание 5. Пользователи с правом редактирования account/settings
SELECT DISTINCT
    u.user_id,
    u.name,
    u.email
FROM start_sa.users AS u
JOIN start_sa.user_roles AS ur
    ON u.user_id = ur.user_id
JOIN start_sa.role_permissions AS rp
    ON ur.role_id = rp.role_id
JOIN start_sa.permissions AS p
    ON rp.permission_id = p.permission_id
WHERE p.resource = 'account/settings'
  AND p.action = 'edit'
ORDER BY u.user_id;
