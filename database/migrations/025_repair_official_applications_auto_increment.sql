SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM official_applications);
SET @rn = 0;
UPDATE official_applications SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'official_applications' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'official_applications' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE official_applications MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
