SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM reports);
SET @rn = 0;
UPDATE reports SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'reports' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'reports' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE reports MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM blotter_reports);
SET @rn = 0;
UPDATE blotter_reports SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blotter_reports' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blotter_reports' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE blotter_reports MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
