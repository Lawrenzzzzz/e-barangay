CREATE OR REPLACE VIEW v_user_accounts AS
SELECT
    u.id AS user_id,
    u.email,
    u.phone,
    u.account_type,
    u.status AS account_status,
    u.email_verified_at,
    u.phone_verified_at,
    u.last_login_at,
    r.code AS role_code,
    r.name AS role_name,
    res.id AS resident_id,
    res.resident_code,
    res.full_name,
    res.household_number,
    res.address_line,
    oa.id AS official_application_id,
    oa.requested_position,
    oa.employee_number,
    oa.status AS official_application_status,
    oa.created_at AS official_application_created_at
FROM users u
JOIN roles r ON r.id = u.role_id
LEFT JOIN (
    SELECT r.id, r.user_id, r.resident_code, r.full_name, r.household_number, r.address_line
    FROM residents r
    JOIN (SELECT user_id, MIN(id) AS id FROM residents GROUP BY user_id) first_res
      ON first_res.id = r.id
) res ON res.user_id = u.id
LEFT JOIN (
    SELECT application.*
    FROM official_applications application
    JOIN (
        SELECT user_id, MAX(id) AS id
        FROM official_applications
        GROUP BY user_id
    ) latest ON latest.id = application.id
) oa ON oa.user_id = u.id
WHERE u.deleted_at IS NULL;
