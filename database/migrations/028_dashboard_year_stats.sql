CREATE TABLE IF NOT EXISTS `dashboard_year_stats` (
  `fiscal_year` smallint(5) UNSIGNED NOT NULL,
  `total_budget` decimal(15,2) NOT NULL DEFAULT 0.00,
  `disbursed` decimal(15,2) NOT NULL DEFAULT 0.00,
  `utilization` decimal(5,2) NOT NULL DEFAULT 0.00,
  `residents_total` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `new_this_month` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `voters` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `voter_pct` decimal(5,2) NOT NULL DEFAULT 0.00,
  `male` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `female` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `male_pct` decimal(5,2) NOT NULL DEFAULT 0.00,
  `female_pct` decimal(5,2) NOT NULL DEFAULT 0.00,
  `age_0_17` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `age_18_34` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `age_35_59` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `age_60_plus` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `blotter_total` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `blotter_resolved` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `blotter_resolved_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `population_labels` text NOT NULL,
  `population_data` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`fiscal_year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `dashboard_year_sectors` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `fiscal_year` smallint(5) UNSIGNED NOT NULL,
  `sector` varchar(50) NOT NULL,
  `allocated` decimal(15,2) NOT NULL DEFAULT 0.00,
  `disbursed` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `dashboard_year_sectors_year_sector` (`fiscal_year`, `sector`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `dashboard_year_stats`
  (`fiscal_year`, `total_budget`, `disbursed`, `utilization`, `residents_total`, `new_this_month`, `voters`, `voter_pct`, `male`, `female`, `male_pct`, `female_pct`, `age_0_17`, `age_18_34`, `age_35_59`, `age_60_plus`, `blotter_total`, `blotter_resolved`, `blotter_resolved_rate`, `population_labels`, `population_data`)
VALUES
  (2024, 40000000.00, 40000000.00, 100.00, 12480, 96, 8736, 70.00, 6110, 6370, 49.00, 51.00, 2870, 3640, 4150, 1820, 320, 288, 90.00, '["2021","2022","2023","2024"]', '[11420,11760,12105,12480]'),
  (2025, 45000000.00, 38250000.00, 85.00, 13120, 112, 9456, 72.10, 6420, 6700, 48.90, 51.10, 2960, 3820, 4360, 1980, 372, 330, 88.70, '["2022","2023","2024","2025"]', '[11760,12105,12480,13120]'),
  (2026, 50000000.00, 32000000.00, 64.00, 13640, 124, 9960, 73.00, 6680, 6960, 49.00, 51.00, 3020, 3950, 4520, 2150, 410, 361, 88.00, '["2023","2024","2025","2026"]', '[12105,12480,13120,13640]')
ON DUPLICATE KEY UPDATE
  `total_budget` = VALUES(`total_budget`),
  `disbursed` = VALUES(`disbursed`),
  `utilization` = VALUES(`utilization`),
  `residents_total` = VALUES(`residents_total`),
  `new_this_month` = VALUES(`new_this_month`),
  `voters` = VALUES(`voters`),
  `voter_pct` = VALUES(`voter_pct`),
  `male` = VALUES(`male`),
  `female` = VALUES(`female`),
  `male_pct` = VALUES(`male_pct`),
  `female_pct` = VALUES(`female_pct`),
  `age_0_17` = VALUES(`age_0_17`),
  `age_18_34` = VALUES(`age_18_34`),
  `age_35_59` = VALUES(`age_35_59`),
  `age_60_plus` = VALUES(`age_60_plus`),
  `blotter_total` = VALUES(`blotter_total`),
  `blotter_resolved` = VALUES(`blotter_resolved`),
  `blotter_resolved_rate` = VALUES(`blotter_resolved_rate`),
  `population_labels` = VALUES(`population_labels`),
  `population_data` = VALUES(`population_data`);

INSERT INTO `dashboard_year_sectors` (`fiscal_year`, `sector`, `allocated`, `disbursed`, `sort_order`)
VALUES
  (2024, 'Infrastructure', 12000000.00, 12000000.00, 1),
  (2024, 'Healthcare', 8000000.00, 8000000.00, 2),
  (2024, 'Education', 7000000.00, 7000000.00, 3),
  (2024, 'Social Services', 8000000.00, 8000000.00, 4),
  (2024, 'Disaster and P&O', 5000000.00, 5000000.00, 5),
  (2025, 'Infrastructure', 13500000.00, 11475000.00, 1),
  (2025, 'Healthcare', 9000000.00, 7650000.00, 2),
  (2025, 'Education', 8000000.00, 6800000.00, 3),
  (2025, 'Social Services', 9000000.00, 7650000.00, 4),
  (2025, 'Disaster and P&O', 5500000.00, 4675000.00, 5),
  (2026, 'Infrastructure', 15000000.00, 9600000.00, 1),
  (2026, 'Healthcare', 10000000.00, 6400000.00, 2),
  (2026, 'Education', 9000000.00, 5760000.00, 3),
  (2026, 'Social Services', 10000000.00, 6400000.00, 4),
  (2026, 'Disaster and P&O', 6000000.00, 3840000.00, 5)
ON DUPLICATE KEY UPDATE
  `allocated` = VALUES(`allocated`),
  `disbursed` = VALUES(`disbursed`),
  `sort_order` = VALUES(`sort_order`);
