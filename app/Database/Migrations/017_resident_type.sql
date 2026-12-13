-- Add resident type (parent/child) used when creating resident accounts.
SET @resident_type_exists := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'residents'
      AND COLUMN_NAME = 'resident_type'
);

SET @resident_type_sql := IF(
    @resident_type_exists = 0,
    "ALTER TABLE residents ADD COLUMN resident_type VARCHAR(10) NULL AFTER household_number",
    'SELECT 1'
);

PREPARE resident_type_stmt FROM @resident_type_sql;
EXECUTE resident_type_stmt;
DEALLOCATE PREPARE resident_type_stmt;
