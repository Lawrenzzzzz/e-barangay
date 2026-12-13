CREATE TABLE IF NOT EXISTS user_permissions (
    user_id INT NOT NULL,
    permission_code VARCHAR(64) NOT NULL,
    granted_by INT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, permission_code)
);

INSERT IGNORE INTO user_permissions (user_id, permission_code, granted_by)
SELECT oa.user_id, 'projects.manage', oa.reviewed_by
FROM official_applications oa
JOIN users u ON u.id = oa.user_id
WHERE oa.status = 'approved'
  AND LOWER(TRIM(oa.requested_position)) IN ('secretary', 'barangay secretary')
  AND u.deleted_at IS NULL;
