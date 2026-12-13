-- Removes seeded demo/sample data only. Preserves real accounts, reports, and records.
-- Safe to run more than once. Run this against the live e-Barangay database.

DROP PROCEDURE IF EXISTS `cleanup_demo_data`;
DELIMITER $$
CREATE PROCEDURE `cleanup_demo_data`()
BEGIN
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'dashboard_year_sectors') THEN
        DROP TABLE `dashboard_year_sectors`;
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'dashboard_year_stats') THEN
        DROP TABLE `dashboard_year_stats`;
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'reports') THEN
        DELETE FROM `reports`
        WHERE `id` IN (101, 102, 103)
          AND `report_type` = 'budget'
          AND `title` LIKE 'Budget and Population Report%';
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'attendance_records') THEN
        DELETE FROM `attendance_records`
        WHERE `user_id` IN (SELECT `id` FROM `users` WHERE `email` LIKE 'sample.resident%@ebarangay.local');
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'auth_tokens') THEN
        DELETE FROM `auth_tokens`
        WHERE `user_id` IN (SELECT `id` FROM `users` WHERE `email` LIKE 'sample.resident%@ebarangay.local');
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'blotter_reports') THEN
        DELETE FROM `blotter_reports`
        WHERE `user_id` IN (SELECT `id` FROM `users` WHERE `email` LIKE 'sample.resident%@ebarangay.local')
           OR `resident_id` IN (SELECT `id` FROM `residents` WHERE `resident_code` LIKE 'BSG-S%');
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'document_requests') THEN
        DELETE FROM `document_requests`
        WHERE `user_id` IN (SELECT `id` FROM `users` WHERE `email` LIKE 'sample.resident%@ebarangay.local')
           OR `resident_id` IN (SELECT `id` FROM `residents` WHERE `resident_code` LIKE 'BSG-S%');
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'official_applications') THEN
        DELETE FROM `official_applications`
        WHERE `user_id` IN (SELECT `id` FROM `users` WHERE `email` LIKE 'sample.resident%@ebarangay.local');
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'payments') THEN
        DELETE FROM `payments`
        WHERE `user_id` IN (SELECT `id` FROM `users` WHERE `email` LIKE 'sample.resident%@ebarangay.local');
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'user_permissions') THEN
        DELETE FROM `user_permissions`
        WHERE `user_id` IN (SELECT `id` FROM `users` WHERE `email` LIKE 'sample.resident%@ebarangay.local');
    END IF;

    DELETE FROM `residents`
    WHERE `resident_code` LIKE 'BSG-S%'
       OR `user_id` IN (SELECT `id` FROM `users` WHERE `email` LIKE 'sample.resident%@ebarangay.local');

    DELETE FROM `users`
    WHERE `email` LIKE 'sample.resident%@ebarangay.local';
END$$
DELIMITER ;

CALL `cleanup_demo_data`();
DROP PROCEDURE IF EXISTS `cleanup_demo_data`;
