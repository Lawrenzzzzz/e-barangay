INSERT IGNORE INTO user_permissions (user_id, permission_code, granted_by)
SELECT oa.user_id, 'budget.manage', oa.reviewed_by
FROM official_applications oa
JOIN users u ON u.id = oa.user_id
WHERE oa.status = 'approved'
  AND LOWER(TRIM(oa.requested_position)) IN ('treasurer', 'barangay treasurer')
  AND u.deleted_at IS NULL;
