-- Add the person named in a blotter report.
SET @reported_user_exists := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'blotter_reports'
      AND COLUMN_NAME = 'reported_user_id'
);

SET @reported_user_sql := IF(
    @reported_user_exists = 0,
    "ALTER TABLE blotter_reports ADD COLUMN reported_user_id BIGINT(20) UNSIGNED NULL DEFAULT NULL AFTER resident_id",
    'SELECT 1'
);

PREPARE reported_user_stmt FROM @reported_user_sql;
EXECUTE reported_user_stmt;
DEALLOCATE PREPARE reported_user_stmt;

SET @reported_resident_exists := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'blotter_reports'
      AND COLUMN_NAME = 'reported_resident_id'
);

SET @reported_resident_sql := IF(
    @reported_resident_exists = 0,
    "ALTER TABLE blotter_reports ADD COLUMN reported_resident_id BIGINT(20) UNSIGNED NULL DEFAULT NULL AFTER reported_user_id",
    'SELECT 1'
);

PREPARE reported_resident_stmt FROM @reported_resident_sql;
EXECUTE reported_resident_stmt;
DEALLOCATE PREPARE reported_resident_stmt;

SET @reported_name_exists := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'blotter_reports'
      AND COLUMN_NAME = 'reported_name'
);

SET @reported_name_sql := IF(
    @reported_name_exists = 0,
    "ALTER TABLE blotter_reports ADD COLUMN reported_name VARCHAR(150) NULL DEFAULT NULL AFTER reported_resident_id",
    'SELECT 1'
);

PREPARE reported_name_stmt FROM @reported_name_sql;
EXECUTE reported_name_stmt;
DEALLOCATE PREPARE reported_name_stmt;

SET @reported_index_exists := (
    SELECT COUNT(*)
    FROM information_schema.STATISTICS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'blotter_reports'
      AND INDEX_NAME = 'idx_blotter_reports_reported'
);

SET @reported_index_sql := IF(
    @reported_index_exists = 0,
    'CREATE INDEX idx_blotter_reports_reported ON blotter_reports (reported_user_id, status)',
    'SELECT 1'
);

PREPARE reported_index_stmt FROM @reported_index_sql;
EXECUTE reported_index_stmt;
DEALLOCATE PREPARE reported_index_stmt;
