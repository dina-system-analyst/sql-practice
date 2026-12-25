-- Задание 3. Пользователи и их роли
SELECT
    u.user_id,
    u.name,
    r.role_name
FROM start_sa.users AS u
JOIN start_sa.user_roles AS ur
    ON u.user_id = ur.user_id
JOIN start_sa.roles AS r
    ON ur.role_id = r.role_id
ORDER BY u.user_id, r.role_name;
