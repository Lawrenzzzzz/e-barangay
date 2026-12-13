SET FOREIGN_KEY_CHECKS = 0;

SET @base_user_id = (SELECT IFNULL(MAX(id), 0) FROM users);
SET @rn = 0;
UPDATE users
   SET id = (@base_user_id + (@rn := @rn + 1))
 WHERE id = 0
 ORDER BY email;

SET @rn = 0;
UPDATE residents
   SET user_id = (@base_user_id + (@rn := @rn + 1)),
       resident_code = CONCAT('BSG-', LPAD(@base_user_id + @rn, 5, '0'))
 WHERE user_id = 0
 ORDER BY created_at, id;

SET @base_resident_id = (SELECT IFNULL(MAX(id), 0) FROM residents);
SET @rn = 0;
UPDATE residents
   SET id = (@base_resident_id + (@rn := @rn + 1))
 WHERE id = 0
 ORDER BY id;

SET @base_token_id = (SELECT IFNULL(MAX(id), 0) FROM auth_tokens);
SET @rn = 0;
UPDATE auth_tokens
   SET id = (@base_token_id + (@rn := @rn + 1))
 WHERE id = 0
 ORDER BY id;

SET FOREIGN_KEY_CHECKS = 1;

UPDATE residents r
  JOIN users u ON u.id = r.user_id
   SET r.resident_code = CONCAT('BSG-', LPAD(u.id, 5, '0'))
 WHERE r.resident_code = 'BSG-00000' OR r.resident_code IS NULL;

SET @users_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'id');
SET @users_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE users MODIFY id ', @users_type, ' NOT NULL AUTO_INCREMENT', IF(@users_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @residents_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'id');
SET @residents_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE residents MODIFY id ', @residents_type, ' NOT NULL AUTO_INCREMENT', IF(@residents_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @tokens_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'auth_tokens' AND COLUMN_NAME = 'id');
SET @tokens_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'auth_tokens' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE auth_tokens MODIFY id ', @tokens_type, ' NOT NULL AUTO_INCREMENT', IF(@tokens_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM announcements);
SET @rn = 0;
UPDATE announcements SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE announcements MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM projects);
SET @rn = 0;
UPDATE projects SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'projects' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'projects' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE projects MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM budgets);
SET @rn = 0;
UPDATE budgets SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budgets' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budgets' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE budgets MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM blotter_reports);
SET @rn = 0;
UPDATE blotter_reports SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blotter_reports' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blotter_reports' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE blotter_reports MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM document_requests);
SET @rn = 0;
UPDATE document_requests SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'document_requests' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'document_requests' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE document_requests MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM payments);
SET @rn = 0;
UPDATE payments SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'payments' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'payments' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE payments MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM reports);
SET @rn = 0;
UPDATE reports SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'reports' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'reports' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE reports MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM official_applications);
SET @rn = 0;
UPDATE official_applications SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'official_applications' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'official_applications' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE official_applications MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @base_id = (SELECT IFNULL(MAX(id), 0) FROM document_types);
SET @rn = 0;
UPDATE document_types SET id = (@base_id + (@rn := @rn + 1)) WHERE id = 0 ORDER BY id;
SET @col_type = (SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'document_types' AND COLUMN_NAME = 'id');
SET @col_pk = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'document_types' AND CONSTRAINT_TYPE = 'PRIMARY KEY');
SET @sql = CONCAT('ALTER TABLE document_types MODIFY id ', @col_type, ' NOT NULL AUTO_INCREMENT', IF(@col_pk = 0, ', ADD PRIMARY KEY (id)', ''));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
