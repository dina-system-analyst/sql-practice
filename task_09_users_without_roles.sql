-- Задание 9. Пользователи, которым не назначена ни одна роль
SELECT
    u.user_id,
    u.name
FROM start_sa.users AS u
LEFT JOIN start_sa.user_roles AS ur
    ON u.user_id = ur.user_id
WHERE ur.user_id IS NULL
ORDER BY u.user_id ASC;
