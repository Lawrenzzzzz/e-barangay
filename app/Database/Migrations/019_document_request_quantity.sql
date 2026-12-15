-- Add the number of documents requested on a document request.
SET @quantity_exists := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'document_requests'
      AND COLUMN_NAME = 'quantity'
);

SET @quantity_sql := IF(
    @quantity_exists = 0,
    "ALTER TABLE document_requests ADD COLUMN quantity INT(10) UNSIGNED NOT NULL DEFAULT 1 AFTER purpose",
    'SELECT 1'
);

PREPARE quantity_stmt FROM @quantity_sql;
EXECUTE quantity_stmt;
DEALLOCATE PREPARE quantity_stmt;
