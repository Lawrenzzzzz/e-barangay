-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql200.byetcluster.com
-- Generation Time: Nov 26, 2026 at 09:37 AM
-- Server version: 11.4.14-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_43432563_e_brgy_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `type` enum('health','education','infrastructure','safety','notice') NOT NULL,
  `title` varchar(160) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `created_by`, `type`, `title`, `content`, `created_at`, `updated_at`) VALUES
(2, 3, 'health', 'awdaw', 'awdaw', '2026-11-04 08:33:57', '2026-11-04 08:33:57'),
(3, 3, 'safety', 'Safety', 'ingatt po', '2026-11-20 00:53:21', '2026-11-23 04:26:09'),
(4, 3, 'notice', 'System Defense', 'December 5, defense ng System kay sir Harold', '2026-11-23 04:26:46', '2026-11-23 04:26:46');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_records`
--

CREATE TABLE `attendance_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `work_date` date NOT NULL,
  `time_in` datetime NOT NULL,
  `time_out` datetime DEFAULT NULL,
  `scanned_in_by` bigint(20) UNSIGNED DEFAULT NULL,
  `scanned_out_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance_records`
--

INSERT INTO `attendance_records` (`id`, `user_id`, `work_date`, `time_in`, `time_out`, `scanned_in_by`, `scanned_out_by`, `created_at`, `updated_at`) VALUES
(4, 3, '2026-11-11', '2026-11-11 17:22:43', '2026-11-11 17:30:03', 6, 6, '2026-11-11 09:22:43', '2026-11-11 09:30:03'),
(6, 22, '2026-11-12', '2026-11-12 14:13:42', '2026-11-12 14:13:48', 6, 6, '2026-11-12 06:13:42', '2026-11-12 06:13:48'),
(7, 3, '2026-11-23', '2026-11-23 00:00:51', '2026-11-23 00:01:04', 6, 6, '2026-11-22 16:00:51', '2026-11-23 04:18:19'),
(8, 32, '2026-11-23', '2026-11-23 12:28:33', '2026-11-23 12:28:38', 6, 6, '2026-11-23 04:28:33', '2026-11-23 04:28:38');

-- --------------------------------------------------------

--
-- Table structure for table `auth_tokens`
--

CREATE TABLE `auth_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` enum('refresh','email_verification','password_reset','phone_verification') NOT NULL,
  `destination` varchar(190) DEFAULT NULL,
  `token_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `requested_ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL
) ;

--
-- Dumping data for table `auth_tokens`
--

INSERT INTO `auth_tokens` (`id`, `user_id`, `type`, `destination`, `token_hash`, `expires_at`, `used_at`, `revoked_at`, `attempts`, `requested_ip`, `user_agent`, `metadata`, `created_at`) VALUES
(1, NULL, 'email_verification', 'lawrencerosario237@gmail.com', '$2y$10$4shIcodJj2B10uG71l6dY.RB5Uvwk2FtPofWbPsUSqREQrZBNShPy', '2026-11-02 15:51:41', NULL, '2026-11-02 15:50:08', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', '{\"purpose\":\"signup_email\"}', '2026-11-02 07:41:41'),
(2, NULL, 'email_verification', 'lawrencerosario237@gmail.com', '$2y$10$B4v/aaWOVyfu.DArZvhG5eOLXHZej2gjREdEK/fSn4gL0exoygyNS', '2026-11-02 16:00:08', NULL, '2026-11-02 15:54:37', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', '{\"purpose\":\"signup_email\"}', '2026-11-02 07:50:09'),
(3, NULL, 'email_verification', 'lawrencerosario237@gmail.com', '53f1a72766f32c07bd2d0d20e9ce92b3530574ffe08c2b3c71d02d84f406f4a8', '2026-11-02 16:09:56', NULL, '2026-11-02 16:02:02', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-02T15:54:56+08:00\"}', '2026-11-02 07:54:38'),
(4, NULL, 'email_verification', 'lawrencerosario237@gmail.com', 'c252a1681d3dd9cee755fe9bae4e4d204fc206c9c583de90404a95eae49f4dbf', '2026-11-02 16:17:16', NULL, '2026-11-02 16:16:02', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-02T16:02:16+08:00\"}', '2026-11-02 08:02:02'),
(5, NULL, 'email_verification', 'lawrencerosario237@gmail.com', '51cd0f1bb96d6132f6aeb8b3276409d380841960a81efa5f771cad4193326a01', '2026-11-02 16:31:16', '2026-11-02 16:16:19', NULL, 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-02T16:16:16+08:00\"}', '2026-11-02 08:16:02'),
(6, NULL, 'email_verification', 'rosariolawrence0@gmail.com', '37dc928aadb196939c11d1e6431fe39c93ce274a7c581cf45aaa82c208b71e32', '2026-11-04 01:00:52', '2026-11-04 00:46:35', NULL, 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-04T00:45:52+08:00\"}', '2026-11-03 16:45:17'),
(7, NULL, 'email_verification', 'lawrencerosario237@gmail.com', 'd4e67d2e4f5cc4cd0ff71c26b1a639576faf342902634d8cbf48faa3a6476bc7', '2026-11-04 13:24:51', NULL, '2026-11-04 13:11:07', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-04T13:09:51+08:00\"}', '2026-11-04 05:09:15'),
(8, NULL, 'email_verification', 'lawrencerosario237@gmail.com', '4780e4bb40cea0c38a8482ff8b9c4239dd508a41935a73ba6d31c97f5602c993', '2026-11-04 13:26:21', '2026-11-04 13:11:24', NULL, 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-04T13:11:21+08:00\"}', '2026-11-04 05:11:07'),
(9, NULL, 'email_verification', 'testlogin8306@example.com', '$2y$10$fhVxK0CDiSE3gbWGreT1Tu6sZgn2cu52IFPN947EvP0fvQpwHs5ZG', '2026-11-04 14:09:22', NULL, NULL, 0, '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.9711', '{\"purpose\":\"signup_email\"}', '2026-11-04 05:59:22'),
(10, NULL, 'email_verification', 'testlogin1712@example.com', '$2y$10$OWj9et9kxnoeS21SLbcO2ugg/pjFwXlmBsR8N0SeJjXa7UM3rk/ue', '2026-11-04 14:09:37', NULL, NULL, 0, '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.9711', '{\"purpose\":\"signup_email\"}', '2026-11-04 05:59:37'),
(11, 8, 'password_reset', 'lawrencerosario237@gmail.com', '3030257a89615d948605fd20f16769148fa6be4732906af941284a032ee6a4ae', '2026-11-09 18:10:58', NULL, '2026-11-22 23:54:19', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '{\"purpose\":\"password_reset\"}', '2026-11-09 09:40:58'),
(12, NULL, 'email_verification', 'rosario@gmail.com', '$2y$10$cbmZAlHgd/w5jA9a4kD0MeG.Rmb27sQf2nOEDmb3nYa1a6Wd/xPPa', '2026-11-11 23:17:27', NULL, NULL, 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '{\"purpose\":\"signup_email\"}', '2026-11-11 15:07:27'),
(13, NULL, 'email_verification', 'angelojamesbalboa127@gmail.com', '$2y$12$/4.A.nkSQDGGVM68DO1CCuXozWvJXYXZOJXy2FeFc1RyScQm6pvV.', '2026-11-20 09:13:02', NULL, '2026-11-23 09:37:25', 0, '103.252.34.6', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\"}', '2026-11-20 01:03:03'),
(14, NULL, 'email_verification', 'verifytest@example.com', '$2y$12$a.hq.D3389EFyzR9NQ6ffuNm6kAU1GX4VVjgzuH7QPYc3WTgFnUIq', '2026-11-22 23:35:05', NULL, NULL, 0, '49.144.37.129', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.9818', '{\"purpose\":\"signup_email\"}', '2026-11-22 15:25:05'),
(15, NULL, 'email_verification', 'rosariolawrence0@gmail.com', '$2y$12$xP6cKRmVLqsgb7sw9IpgAurKhmDT.x75sZ1lCibOVO8ehK5eId29C', '2026-11-22 23:36:32', NULL, '2026-11-22 23:30:22', 0, '49.144.37.129', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '{\"purpose\":\"signup_email\"}', '2026-11-22 15:26:32'),
(16, NULL, 'email_verification', 'rosariolawrence0@gmail.com', 'c93876199d7e08d6c8408b6ae89363fe73865a30ac246ad4685c5497ed0bad92', '2026-11-22 23:45:57', '2026-11-22 23:31:33', NULL, 0, '49.144.37.129', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-22T23:30:57+08:00\"}', '2026-11-22 15:30:22'),
(17, NULL, 'email_verification', 'rosariolawrence0@gmail.com', '$2y$12$VZ0uH48C/DrykH209j6E1.B7P.NdtQOoJQx9wvSb.PmIg4JmDH6sa', '2026-11-22 23:54:18', NULL, '2026-11-22 23:50:15', 0, '49.144.37.129', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '{\"purpose\":\"signup_email\"}', '2026-11-22 15:44:19'),
(18, NULL, 'email_verification', 'rosariolawrence0@gmail.com', '$2y$12$IxMinz1p6JIV1NZdJoBdmOyiT1/KqoIxLbGl1danHgqWwW5EcEoyi', '2026-11-23 00:00:15', NULL, '2026-11-23 11:33:03', 0, '49.144.37.129', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '{\"purpose\":\"signup_email\"}', '2026-11-22 15:50:15'),
(19, 8, 'password_reset', 'lawrencerosario237@gmail.com', '637cd46a77f138f4eb2817e7316369e17146914ee6508ff36a619a5f797f982c', '2026-11-23 00:24:19', NULL, NULL, 0, '49.144.37.129', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '{\"purpose\":\"password_reset\"}', '2026-11-22 15:54:19'),
(20, NULL, 'email_verification', 'angelojamesbalboa127@gmail.com', '243394125e03a9b5b1a2978734cdcf6ceca55e2196a17ce0c12b9c2ca9be0880', '2026-11-23 09:52:49', '2026-11-23 09:37:53', NULL, 0, '103.252.34.6', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-23T09:37:49+08:00\"}', '2026-11-23 01:37:25'),
(21, NULL, 'email_verification', 'rosariolawrence0@gmail.com', 'ed1b06beab3dbb868dde7f2b7bfbad83f9925f74201b199d6ec95910bd400772', '2026-11-23 11:48:18', '2026-11-23 11:33:22', NULL, 0, '49.144.37.129', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-23T11:33:18+08:00\"}', '2026-11-23 03:33:04'),
(22, NULL, 'email_verification', 'margaaldea1406@gmail.com', '10e4a71e8ebe9a52c2dcfbe960c4da565eab3795c1b855c3d692066a246c8234', '2026-11-23 12:06:16', '2026-11-23 11:51:21', NULL, 0, '180.195.199.54', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-23T11:51:16+08:00\"}', '2026-11-23 03:50:35'),
(23, 32, 'password_reset', 'angelojamesbalboa127@gmail.com', '491217e525ae6003b733f52b4172133500e4fecce720eec6a2d500884da0731d', '2026-11-23 14:32:35', '2026-11-23 14:03:15', NULL, 0, '180.191.74.159', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.5 Mobile/15E148 Safari/604.1', '{\"purpose\":\"password_reset\"}', '2026-11-23 06:02:35'),
(24, NULL, 'email_verification', 'samaniegofaith6@gmail.com', '49639af586e015725734f5ed33c3cad2f9c2b1efb9506319535dd0557fd703f4', '2026-11-23 14:50:54', '2026-11-23 14:36:03', NULL, 0, '180.195.196.59', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-23T14:35:54+08:00\"}', '2026-11-23 06:35:37');

-- --------------------------------------------------------

--
-- Table structure for table `barangay_settings`
--

CREATE TABLE `barangay_settings` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `barangay_name` varchar(150) NOT NULL DEFAULT '',
  `municipality` varchar(150) NOT NULL DEFAULT '',
  `province` varchar(150) NOT NULL DEFAULT '',
  `chairman` varchar(150) NOT NULL DEFAULT '',
  `term` varchar(60) NOT NULL DEFAULT '',
  `puroks` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `sitios` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `contact_number` varchar(20) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `office_address` varchar(255) NOT NULL DEFAULT '',
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barangay_settings`
--

INSERT INTO `barangay_settings` (`id`, `barangay_name`, `municipality`, `province`, `chairman`, `term`, `puroks`, `sitios`, `contact_number`, `email`, `office_address`, `updated_by`, `updated_at`) VALUES
(1, 'Barangay Bucana', 'Nasugbu', 'Batangas', 'Chairman', '2022-2025', 0, 0, NULL, NULL, '', 6, '2026-11-11 12:18:44');

-- --------------------------------------------------------

--
-- Table structure for table `blotter_reports`
--

CREATE TABLE `blotter_reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference_no` varchar(30) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `resident_id` bigint(20) UNSIGNED NOT NULL,
  `filed_by` varchar(150) NOT NULL,
  `address_line` varchar(255) NOT NULL,
  `subject` varchar(160) NOT NULL,
  `details` text NOT NULL,
  `status` enum('pending','under_review','scheduled','resolved','dismissed','referred','cancelled') NOT NULL DEFAULT 'pending',
  `remarks` varchar(255) DEFAULT NULL,
  `resolution` text DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blotter_reports`
--

INSERT INTO `blotter_reports` (`id`, `reference_no`, `user_id`, `resident_id`, `filed_by`, `address_line`, `subject`, `details`, `status`, `remarks`, `resolution`, `reviewed_by`, `reviewed_at`, `resolved_at`, `created_at`, `updated_at`) VALUES
(4, 'BL-2026-7297', 8, 7, 'Juan Ponce Dela Cruz', 'Bucana, Nasugbu', 'Noise Complaint', 'Napaka-ingay ng kapitbahay', 'resolved', NULL, NULL, 3, '2026-11-04 15:47:33', '2026-11-04 15:47:36', '2026-11-04 07:37:50', '2026-11-04 07:47:36'),
(5, 'BL-2026-7389', 8, 7, 'Juan Ponce Dela Cruz', 'Bucana, Nasugbu', 'Noise Complaint', 'Napaka-ingay ng videoke', 'resolved', NULL, NULL, 3, '2026-11-04 15:49:37', '2026-11-04 16:11:57', '2026-11-04 07:49:22', '2026-11-04 08:11:57');

-- --------------------------------------------------------

--
-- Table structure for table `budgets`
--

CREATE TABLE `budgets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fiscal_year` smallint(5) UNSIGNED NOT NULL,
  `total_budget` decimal(15,2) NOT NULL DEFAULT 0.00,
  `allocation_locked_at` datetime DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budgets`
--

INSERT INTO `budgets` (`id`, `fiscal_year`, `total_budget`, `allocation_locked_at`, `created_by`, `created_at`, `updated_at`) VALUES
(4, 2026, '50010000.00', '2026-11-06 23:59:48', 6, '2026-11-06 15:59:48', '2026-11-20 00:38:18');

-- --------------------------------------------------------

--
-- Table structure for table `budget_allocations`
--

CREATE TABLE `budget_allocations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `budget_id` bigint(20) UNSIGNED NOT NULL,
  `sector` enum('Infrastructure','Healthcare','Education','Social Services','Disaster and P&O') NOT NULL,
  `amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `disbursed_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budget_allocations`
--

INSERT INTO `budget_allocations` (`id`, `budget_id`, `sector`, `amount`, `disbursed_amount`, `created_at`, `updated_at`) VALUES
(25, 4, 'Infrastructure', '10000000.00', '1111111.00', '2026-11-06 16:00:18', '2026-11-10 17:11:38'),
(26, 4, 'Healthcare', '10000000.00', '0.00', '2026-11-06 16:00:18', '2026-11-06 16:00:18'),
(27, 4, 'Education', '10000000.00', '2000000.00', '2026-11-06 16:00:18', '2026-11-20 00:45:47'),
(28, 4, 'Social Services', '10000000.00', '0.00', '2026-11-06 16:00:18', '2026-11-06 16:00:18'),
(29, 4, 'Disaster and P&O', '10000000.00', '0.00', '2026-11-06 16:00:18', '2026-11-06 16:00:18');

-- --------------------------------------------------------

--
-- Table structure for table `document_requests`
--

CREATE TABLE `document_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference_no` varchar(30) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `resident_id` bigint(20) UNSIGNED NOT NULL,
  `document_type_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `resident_code` varchar(30) NOT NULL,
  `address_line` varchar(255) NOT NULL,
  `household_number` varchar(40) DEFAULT NULL,
  `purpose` varchar(300) NOT NULL,
  `fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','processing','for_payment','ready','released','rejected','cancelled') NOT NULL DEFAULT 'pending',
  `remarks` varchar(255) DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `released_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_requests`
--

INSERT INTO `document_requests` (`id`, `reference_no`, `user_id`, `resident_id`, `document_type_id`, `full_name`, `resident_code`, `address_line`, `household_number`, `purpose`, `fee`, `status`, `remarks`, `reviewed_by`, `reviewed_at`, `released_at`, `created_at`, `updated_at`) VALUES
(0, 'BI-2026-6125', 36, 24, 2, 'Chumchum Samaniego', 'BSG-00036', 'Hahaha street', '123', 'Scholarship', '50.00', 'pending', NULL, NULL, NULL, NULL, '2026-11-23 06:38:12', '2026-11-23 06:38:12'),
(6, 'BI-2026-8663', 8, 7, 1, 'Juan Ponce Dela Cruz', 'BSG-00008', 'Bucana, Nasugbu', '122', 'I am opening a business', '50.00', 'released', NULL, 3, '2026-11-04 14:45:58', '2026-11-04 15:12:50', '2026-11-04 06:23:54', '2026-11-04 07:12:50'),
(11, 'BI-2026-5225', 8, 7, 1, 'Juan Ponce Dela Cruz', 'BSG-00008', 'Bucana, Nasugbu', '122', 'awdwa', '50.00', 'released', NULL, 3, '2026-11-05 14:35:14', '2026-11-05 14:35:27', '2026-11-05 06:13:22', '2026-11-05 06:35:27'),
(12, 'BI-2026-9965', 8, 7, 2, 'Juan Ponce Dela Cruz', 'BSG-00008', 'Bucana, Nasugbu', '122', 'awdwa', '0.00', 'released', NULL, 3, '2026-11-05 14:14:49', '2026-11-05 14:15:18', '2026-11-05 06:14:14', '2026-11-05 06:15:18');

-- --------------------------------------------------------

--
-- Table structure for table `document_types`
--

CREATE TABLE `document_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` varchar(255) NOT NULL,
  `fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `processing_days` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_types`
--

INSERT INTO `document_types` (`id`, `code`, `name`, `description`, `fee`, `processing_days`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'clearance', 'Barangay Clearance', 'Proof of good standing, usually required for work and permits.', '50.00', 2, 1, 1, '2026-11-03 02:09:27', '2026-11-10 04:47:52'),
(2, 'indigency', 'Certificate of Indigency', 'Confirms your household qualifies for free assistance and fee waivers.', '50.00', 1, 1, 2, '2026-11-03 02:09:27', '2026-11-22 06:49:10'),
(3, 'residency', 'Certificate of Residency', 'Confirms that you live in the barangay.', '40.00', 0, 1, 3, '2026-11-03 02:09:27', '2026-11-10 04:48:17');

-- --------------------------------------------------------

--
-- Table structure for table `official_applications`
--

CREATE TABLE `official_applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `requested_position` varchar(80) NOT NULL,
  `employee_number` varchar(40) NOT NULL,
  `status` enum('pending','approved','rejected','cancelled') NOT NULL DEFAULT 'pending',
  `remarks` varchar(255) DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `official_applications`
--

INSERT INTO `official_applications` (`id`, `user_id`, `requested_position`, `employee_number`, `status`, `remarks`, `reviewed_by`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(6, 22, 'Barangay Treasurer', 'EMP-0022', 'approved', NULL, 6, '2026-11-12 14:12:34', '2026-11-12 06:12:34', '2026-11-12 06:12:34'),
(7, 0, 'Kagawad', 'EMP-0000', 'approved', NULL, 6, '2026-11-20 22:22:07', '2026-11-20 14:22:07', '2026-11-23 05:26:36'),
(8, 0, 'Barangay Treasurer', 'EMP-0000', 'approved', NULL, 6, '2026-11-22 14:13:30', '2026-11-22 06:13:30', '2026-11-23 05:26:36'),
(9, 0, 'Barangay Treasurer', 'EMP-0000', 'approved', NULL, 6, '2026-11-22 14:23:13', '2026-11-22 06:23:13', '2026-11-23 05:26:36'),
(10, 31, 'Barangay Treasurer', 'EMP-0031', 'approved', NULL, 6, '2026-11-23 12:20:35', '2026-11-23 04:20:35', '2026-11-23 05:26:36'),
(11, 32, 'Barangay Treasurer', 'EMP-0032', 'approved', NULL, 6, '2026-11-23 12:27:30', '2026-11-23 04:27:30', '2026-11-23 05:26:36'),
(12, 37, 'Barangay Secretary', 'EMP-0037', 'approved', NULL, 6, '2026-11-23 22:37:48', '2026-11-23 14:37:48', '2026-11-23 14:37:48'),
(13, 38, 'Barangay Treasurer', 'EMP-0038', 'approved', NULL, 6, '2026-11-26 18:22:28', '2026-11-26 10:22:28', '2026-11-26 10:22:28');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `document_request_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `received_by` bigint(20) UNSIGNED DEFAULT NULL,
  `payee` varchar(150) NOT NULL,
  `payment_method` enum('cash','online') NOT NULL DEFAULT 'cash',
  `reference_no` varchar(80) NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('received','pending','void') NOT NULL DEFAULT 'received',
  `paid_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `document_request_id`, `user_id`, `received_by`, `payee`, `payment_method`, `reference_no`, `amount`, `status`, `paid_at`, `created_at`, `updated_at`) VALUES
(5, 6, 8, 3, 'secretary@ebarangay.local', 'cash', 'CASH-20261104-319018', '50.00', 'received', '2026-11-04 15:12:50', '2026-11-04 07:12:50', '2026-11-04 07:12:50'),
(6, 11, 8, 3, 'secretary@ebarangay.local', 'cash', 'CASH-20261105-955237', '50.00', 'received', '2026-11-05 14:35:27', '2026-11-05 06:35:27', '2026-11-05 06:35:27');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(160) NOT NULL,
  `sector` varchar(60) NOT NULL,
  `description` text DEFAULT NULL,
  `budget` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('planned','ongoing','completed') NOT NULL DEFAULT 'planned',
  `progress` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `start_date` varchar(40) DEFAULT NULL,
  `target_date` varchar(40) DEFAULT NULL,
  `report_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL
) ;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `title`, `sector`, `description`, `budget`, `status`, `progress`, `start_date`, `target_date`, `report_data`, `created_by`, `created_at`, `updated_at`) VALUES
(4, 'Educational Assistance', 'Education', 'We will be giving a educational assistance for colleges, jhs, shs, elementary', '500000.00', 'completed', 100, NULL, NULL, NULL, 6, '2026-11-09 06:00:03', '2026-11-09 06:01:02'),
(5, 'Educational Assistance', 'Education', 'We will be giving educational assistance', '500000.00', 'completed', 100, NULL, NULL, NULL, 6, '2026-11-09 06:01:56', '2026-11-09 06:08:18'),
(6, 'awdwa', 'Infrastructure', 'awdwa', '1111111.00', 'completed', 100, 'awdwa', 'awdaw', '{\"province\":\"Batangas\",\"municipality\":\"Nasugbu\",\"barangay\":\"Barangay Bucana\",\"location\":\"awdwa\",\"category\":\"Infrastructure Development\",\"contractor\":\"awdwa\",\"description\":\"wdwa\",\"objectives\":\"awdwad\",\"total_budget\":\"1111111\",\"fund_source\":\"Municipal Fund\",\"challenges\":\"awdaw\",\"actions\":\"awdaw\",\"recommendations\":\"awdwa\",\"prepared_by\":\"awdwa\",\"reviewed_by\":\"awdwa\",\"approved_by\":\"wadwa\",\"date\":\"10/06/2027\"}', 6, '2026-11-10 13:58:01', '2026-11-10 17:11:38'),
(7, 'awdwa', 'Education', 'awdwa', '1000000.00', 'completed', 100, '11/20/2026', '11/30/2026', '{\"province\":\"Batangas\",\"municipality\":\"Nasugbu\",\"barangay\":\"Barangay Bucana\",\"location\":\"miralles\",\"category\":\"Education\",\"contractor\":\"discaya\",\"description\":\"nothing\",\"objectives\":\"nothing\",\"total_budget\":\"1000000\",\"fund_source\":\"Barangay Fund\",\"challenges\":\"secret\",\"actions\":\"secret\",\"recommendations\":\"wala\",\"prepared_by\":\"wla\",\"reviewed_by\":\"wala\",\"approved_by\":\"wala\",\"date\":\"11/20/2026\"}', 6, '2026-11-10 17:16:45', '2026-11-20 00:45:47'),
(8, 'awdawawdwadwa', 'Health', 'awddwadwa', '111111.00', 'planned', 0, NULL, NULL, NULL, 6, '2026-11-12 06:08:50', '2026-11-12 06:08:50'),
(0, 'Bridge', 'Infrastructure', 'Fixing the bridge', '1000000.00', 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:40:40', '2026-11-20 00:40:40'),
(0, 'Bridge', 'Infrastructure', 'Fixing the bridge', '1000000.00', 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:40:53', '2026-11-20 00:40:53'),
(0, 'Bridge', 'Infrastructure', 'Fixing the bridge', '500.00', 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:41:11', '2026-11-20 00:41:11'),
(0, 'Bridge', 'Infrastructure', 'Fixing the bridge', '500.00', 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:42:12', '2026-11-20 00:42:12'),
(0, 'Brgy Hall', 'Infrastructure', 'pinturahan', '10000.00', 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:59:53', '2026-11-20 00:59:53'),
(0, 'CR sa brgy hall', 'Infrastructure', 'aayusin', '10000.00', 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 01:01:39', '2026-11-20 01:01:39'),
(0, 'patubig', 'Infrastructure', 'g', '10000.00', 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 05:45:45', '2026-11-20 05:45:45');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `report_type` varchar(40) NOT NULL,
  `title` varchar(160) NOT NULL,
  `report_year` smallint(5) UNSIGNED NOT NULL,
  `barangay_name` varchar(120) NOT NULL,
  `municipality` varchar(120) NOT NULL,
  `chairman_name` varchar(150) NOT NULL,
  `generated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `generated_at` datetime NOT NULL,
  `data` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `report_type`, `title`, `report_year`, `barangay_name`, `municipality`, `chairman_name`, `generated_by`, `generated_at`, `data`, `created_at`) VALUES
(2, 'residents', 'Residents Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 3, '2026-11-05 15:21:14', '[{\"resident_code\":\"BSG-00006\",\"first_name\":\"Choi\",\"middle_name\":\"\",\"last_name\":\"Batumbakal\",\"suffix\":\"\",\"address_line\":\"Barangay San Isidro\",\"birth_date\":\"\",\"sex\":\"\",\"civil_status\":\"\"},{\"resident_code\":\"BSG-00007\",\"first_name\":\"Juan\",\"middle_name\":\"Lozada\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Bucana, Nasugbu\",\"birth_date\":\"2006-04-27\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00008\",\"first_name\":\"Juan\",\"middle_name\":\"Ponce\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Bucana, Nasugbu\",\"birth_date\":\"2006-04-27\",\"sex\":\"male\",\"civil_status\":\"single\"}]', '2026-11-05 07:21:14'),
(6, 'payments', 'Payments Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 3, '2026-11-05 19:14:06', '[{\"reference_no\":\"CASH-20261104-319018\",\"request_reference\":\"BI-2026-8663\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-04 15:12:50\",\"status_label\":\"Received\"},{\"reference_no\":\"CASH-20261105-955237\",\"request_reference\":\"BI-2026-5225\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-05 14:35:27\",\"status_label\":\"Received\"}]', '2026-11-05 11:14:06'),
(7, 'residents', 'Residents Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 3, '2026-11-09 17:41:37', '[{\"resident_code\":\"BSG-00006\",\"first_name\":\"Choi\",\"middle_name\":\"\",\"last_name\":\"Batumbakal\",\"suffix\":\"\",\"address_line\":\"Barangay San Isidro\",\"birth_date\":\"\",\"sex\":\"\",\"civil_status\":\"\"},{\"resident_code\":\"BSG-00007\",\"first_name\":\"Juan\",\"middle_name\":\"Lozada\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Bucana, Nasugbu\",\"birth_date\":\"2006-04-27\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00008\",\"first_name\":\"Juan\",\"middle_name\":\"Ponce\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Bucana, Nasugbu\",\"birth_date\":\"2006-04-27\",\"sex\":\"male\",\"civil_status\":\"single\"}]', '2026-11-09 09:41:37'),
(9, 'projects', 'Project Implementation Report: awdwa', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 6, '2026-11-10 22:06:09', '[{\"project_title\":\"awdwa\",\"sector\":\"Infrastructure\",\"province\":\"Batangas\",\"municipality\":\"Nasugbu\",\"barangay\":\"Barangay Bucana\",\"location\":\"awdwa\",\"category\":\"Infrastructure Development\",\"contractor\":\"awdwa\",\"start_date\":\"awdwa\",\"target_date\":\"awdaw\",\"description\":\"wdwa\",\"objectives\":\"awdwad\",\"total_budget\":1111111,\"fund_source\":\"Municipal Fund\",\"challenges\":\"awdaw\",\"actions\":\"awdaw\",\"recommendations\":\"awdwa\",\"prepared_by\":\"awdwa\",\"reviewed_by\":\"awdwa\",\"approved_by\":\"wadwa\",\"report_date\":\"10/06/2027\"}]', '2026-11-10 14:06:09'),
(11, 'projects', 'Project Implementation Report: awdwa', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 6, '2026-11-20 08:45:37', '[{\"project_title\":\"awdwa\",\"sector\":\"Education\",\"province\":\"Batangas\",\"municipality\":\"Nasugbu\",\"barangay\":\"Barangay Bucana\",\"location\":\"miralles\",\"category\":\"Education\",\"contractor\":\"discaya\",\"start_date\":\"11/20/2026\",\"target_date\":\"11/30/2026\",\"description\":\"nothing\",\"objectives\":\"nothing\",\"total_budget\":1000000,\"fund_source\":\"Barangay Fund\",\"challenges\":\"secret\",\"actions\":\"secret\",\"recommendations\":\"wala\",\"prepared_by\":\"wla\",\"reviewed_by\":\"wala\",\"approved_by\":\"wala\",\"report_date\":\"11/20/2026\"}]', '2026-11-20 00:45:38'),
(21, 'residents', 'Residents Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 3, '2026-11-23 12:53:49', '[{\"resident_code\":\"BSG-00028\",\"first_name\":\"Keith Lheonard\",\"middle_name\":\"\",\"last_name\":\"Aldea\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2009-11-01\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00026\",\"first_name\":\"Marga\",\"middle_name\":\"\",\"last_name\":\"Aldea\",\"suffix\":\"\",\"address_line\":\"purok 1\",\"birth_date\":\"2000-10-14\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00030\",\"first_name\":\"Kharl Yvan\",\"middle_name\":\"Avena\",\"last_name\":\"Aronzado\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2005-10-07\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00029\",\"first_name\":\"Bianca Ysabelle\",\"middle_name\":\"\",\"last_name\":\"Avena\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2004-06-02\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00006\",\"first_name\":\"Choi\",\"middle_name\":\"\",\"last_name\":\"Batumbakal\",\"suffix\":\"\",\"address_line\":\"Barangay San Isidro\",\"birth_date\":\"\",\"sex\":\"\",\"civil_status\":\"\"},{\"resident_code\":\"BSG-00027\",\"first_name\":\"Clouie Margarette\",\"middle_name\":\"Aldea\",\"last_name\":\"Bendicio\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2000-10-14\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00025\",\"first_name\":\"Rosario\",\"middle_name\":\"Lozada\",\"last_name\":\"Mark Lawrence\",\"suffix\":\"\",\"address_line\":\"Bucana, Nasugbu\",\"birth_date\":\"2006-04-27\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00008\",\"first_name\":\"Lawrence\",\"middle_name\":\"\",\"last_name\":\"Rosario\",\"suffix\":\"\",\"address_line\":\"Bucana, Nasugbu\",\"birth_date\":\"2006-04-27\",\"sex\":\"male\",\"civil_status\":\"single\"}]', '2026-11-23 04:53:49'),
(22, 'payments', 'Payments Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 31, '2026-11-23 14:23:00', '[{\"reference_no\":\"CASH-20261104-319018\",\"request_reference\":\"BI-2026-8663\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-04 15:12:50\",\"status_label\":\"Received\"},{\"reference_no\":\"CASH-20261105-955237\",\"request_reference\":\"BI-2026-5225\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-05 14:35:27\",\"status_label\":\"Received\"}]', '2026-11-23 06:23:00'),
(23, 'payments', 'Payments Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 3, '2026-11-26 22:31:34', '[{\"reference_no\":\"CASH-20261104-319018\",\"request_reference\":\"BI-2026-8663\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-04 15:12:50\",\"status_label\":\"Received\"},{\"reference_no\":\"CASH-20261105-955237\",\"request_reference\":\"BI-2026-5225\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-05 14:35:27\",\"status_label\":\"Received\"}]', '2026-11-26 14:31:33'),
(24, 'payments', 'Payments Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 3, '2026-11-26 22:32:36', '[{\"reference_no\":\"CASH-20261104-319018\",\"request_reference\":\"BI-2026-8663\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-04 15:12:50\",\"status_label\":\"Received\"},{\"reference_no\":\"CASH-20261105-955237\",\"request_reference\":\"BI-2026-5225\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-05 14:35:27\",\"status_label\":\"Received\"}]', '2026-11-26 14:32:35');

-- --------------------------------------------------------

--
-- Table structure for table `residents`
--

CREATE TABLE `residents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `resident_code` varchar(30) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `first_name` varchar(80) DEFAULT NULL,
  `middle_name` varchar(80) DEFAULT NULL,
  `last_name` varchar(80) DEFAULT NULL,
  `suffix` varchar(20) DEFAULT NULL,
  `household_number` varchar(40) DEFAULT NULL,
  `address_line` varchar(255) NOT NULL,
  `birth_date` date DEFAULT NULL,
  `sex` enum('male','female','other') DEFAULT NULL,
  `civil_status` enum('single','married','widowed','separated','annulled') DEFAULT NULL,
  `profile_completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `residents`
--

INSERT INTO `residents` (`id`, `user_id`, `resident_code`, `full_name`, `first_name`, `middle_name`, `last_name`, `suffix`, `household_number`, `address_line`, `birth_date`, `sex`, `civil_status`, `profile_completed_at`, `created_at`, `updated_at`) VALUES
(5, 6, 'BSG-00006', 'Capt. Choi Seungcheol Batumbakal', 'Choi', NULL, 'Batumbakal', NULL, NULL, 'Barangay San Isidro', NULL, NULL, NULL, NULL, '2026-11-02 16:39:45', '2026-11-02 16:39:45'),
(7, 8, 'BSG-00008', 'Lawrence Rosario', 'Lawrence', NULL, 'Rosario', NULL, '122', 'Bucana, Nasugbu', '2006-04-27', 'male', 'single', '2026-11-04 13:44:40', '2026-11-04 05:11:24', '2026-11-10 05:58:11'),
(15, 25, 'BSG-00025', 'Rosario Lozada Mark Lawrence', 'Rosario', 'Lozada', 'Mark Lawrence', NULL, '133', 'Bucana, Nasugbu', '2006-04-27', 'male', 'single', '2026-11-23 11:33:51', '2026-11-23 03:33:22', '2026-11-23 03:33:51'),
(16, 26, 'BSG-00026', 'Marga Aldea', 'Marga', NULL, 'Aldea', NULL, NULL, 'purok 1', '2000-10-14', 'female', 'single', '2026-11-23 11:52:06', '2026-11-23 03:51:21', '2026-11-23 03:52:06'),
(17, 27, 'BSG-00027', 'Clouie Margarette Aldea Bendicio', 'Clouie Margarette', 'Aldea', 'Bendicio', NULL, NULL, 'Purok 1A', '2000-10-14', 'female', 'single', '2026-11-23 12:04:57', '2026-11-23 04:04:57', '2026-11-23 04:04:57'),
(18, 28, 'BSG-00028', 'Keith Lheonard Aldea', 'Keith Lheonard', NULL, 'Aldea', NULL, '112', 'Purok 1A', '2009-11-01', 'male', 'single', '2026-11-23 12:10:56', '2026-11-23 04:10:56', '2026-11-23 04:10:56'),
(19, 29, 'BSG-00029', 'Bianca Ysabelle Avena', 'Bianca Ysabelle', NULL, 'Avena', NULL, '112', 'Purok 1A', '2004-06-02', 'female', 'single', '2026-11-23 12:12:06', '2026-11-23 04:12:06', '2026-11-23 04:12:06'),
(20, 30, 'BSG-00030', 'Kharl Yvan Avena Aronzado', 'Kharl Yvan', 'Avena', 'Aronzado', NULL, '113', 'Purok 1A', '2005-10-07', 'male', 'single', '2026-11-23 12:14:29', '2026-11-23 04:14:29', '2026-11-23 04:14:29'),
(21, 33, 'BSG-00033', 'Lawrence Lozada Rosario', 'Lawrence', 'Lozada', 'Rosario', NULL, NULL, '144 Fe Street, Barangay 6, Balayan', '2005-10-10', 'male', 'single', '2026-11-23 13:49:13', '2026-11-23 05:49:13', '2026-11-23 05:49:13'),
(22, 34, 'BSG-00034', 'Lawrence Lozada Rosario', 'Lawrence', 'Lozada', 'Rosario', NULL, '222', 'Dyan lang sa tabi, Nasugbu', '2026-11-23', 'male', 'single', '2026-11-23 13:58:51', '2026-11-23 05:58:51', '2026-11-23 05:58:51'),
(23, 35, 'BSG-00035', 'Lawrenz Lozada Rosario', 'Lawrenz', 'Lozada', 'Rosario', NULL, '222', 'Dyan lang sa tabi, Nasugbu', '2006-04-27', 'male', 'single', '2026-11-23 14:04:17', '2026-11-23 06:04:17', '2026-11-23 06:04:17'),
(24, 36, 'BSG-00036', 'Chumchum Samaniego', 'Chumchum', NULL, 'Samaniego', NULL, '123', 'Hahaha street', '2005-12-21', 'female', 'single', '2026-11-23 14:37:09', '2026-11-23 06:36:03', '2026-11-23 06:37:09');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `code`, `name`, `description`, `is_system`, `created_at`, `updated_at`) VALUES
(1, 'resident', 'Resident / User', 'Registered resident account with access to the resident portal.', 1, '2026-10-31 09:03:08', '2026-10-31 09:05:06'),
(2, 'official', 'Barangay Official', 'Barangay official account with access to official functions.', 1, '2026-10-31 09:03:08', '2026-10-31 09:05:06'),
(3, 'admin', 'Admin / Barangay Captain', 'Barangay captain or administrator with full access.', 1, '2026-10-31 09:03:08', '2026-10-31 09:05:06');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(190) NOT NULL,
  `full_name` varchar(150) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `avatar_filename` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `account_type` enum('resident','official') NOT NULL DEFAULT 'resident',
  `status` enum('pending','active','suspended','deactivated') NOT NULL DEFAULT 'pending',
  `email_verified_at` datetime DEFAULT NULL,
  `phone_verified_at` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `password_changed_at` datetime DEFAULT NULL,
  `failed_login_attempts` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `email`, `full_name`, `phone`, `avatar_filename`, `password_hash`, `account_type`, `status`, `email_verified_at`, `phone_verified_at`, `last_login_at`, `password_changed_at`, `failed_login_attempts`, `locked_until`, `created_at`, `updated_at`, `deleted_at`) VALUES
(3, 2, 'secretary@ebarangay.local', 'Secretary', '09191234567', 'user-3-f02ea358a0c315f2.webp', '$2y$12$kyIQlIS8Ep3G8g3mBqm2JOw0Ij7ZcIH.vjoLwM0tHb0cgTKTIPrGa', 'official', 'active', '2026-10-31 17:03:08', '2026-10-31 17:03:08', '2026-11-26 22:28:30', '2026-11-16 13:06:00', 0, NULL, '2026-10-31 09:03:08', '2026-11-26 14:28:30', NULL),
(6, 3, 'admin@ebarangay.local', 'Chairman', '09201234567', NULL, '$2y$10$EPL/s2TC2FxIv3M6qVvYPOUZQSHYva4mN6P7S/lHmRig8iAgCs3gW', 'official', 'active', '2026-11-03 00:39:45', '2026-11-03 00:39:45', '2026-11-26 22:22:36', '2026-11-11 20:19:30', 5, '2026-11-26 22:49:41', '2026-11-02 16:39:45', '2026-11-26 14:34:41', NULL),
(8, 1, 'lawrencerosario237@gmail.com', 'Lawrence Rosario', '09918621341', 'user-8-c0afa25065f084ae.png', '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-04 13:11:24', NULL, '2026-11-22 23:50:06', '2026-11-04 13:11:24', 0, NULL, '2026-11-04 05:11:24', '2026-11-22 15:50:06', NULL),
(25, 1, 'rosariolawrence0@gmail.com', NULL, '09111111111', NULL, '$2y$12$.0JyJUJIKZb72ONAeD7LjuHHakYKZyRaq.4Dewz9LdanGymRx0/Eu', 'resident', 'deactivated', '2026-11-23 11:33:22', NULL, '2026-11-23 11:33:26', '2026-11-23 11:33:22', 0, NULL, '2026-11-23 03:33:22', '2026-11-23 06:06:18', '2026-11-23 14:06:18'),
(26, 1, 'margaaldea1406@gmail.com', 'Marga Aldea', '09481361596', 'user-26-daa8950de770c301.jpg', '$2y$12$T6Oiqn408QunhRzmB4gsAuX5uCoCHkcZlGkGAQcP6Z3CsEM83M7Fu', 'resident', 'deactivated', '2026-11-23 11:51:21', NULL, '2026-11-23 12:56:40', '2026-11-23 11:51:21', 0, NULL, '2026-11-23 03:51:21', '2026-11-23 06:07:34', '2026-11-23 14:07:34'),
(27, 1, 'klowymargarette@gmail.com', NULL, '09057341079', NULL, '$2y$12$XSyFfbUIJqo0G5ZyJUtlu.evUspGvzilMMXWOsyZjXkdms4X5o83y', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 04:04:57', '2026-11-23 04:04:57', NULL),
(28, 1, 'lheonardkeith@gmail.com', NULL, '09645577668', NULL, '$2y$12$InHtju/68k7uoAo5PXFzB.PoSJMsIZUJwcPoUHX9VqkMdEeSyBcMG', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 04:10:56', '2026-11-23 04:10:56', NULL),
(29, 1, 'ysabelleavena@gmail.com', NULL, '09123456786', NULL, '$2y$12$lRvfttX7gjxkzUEQ0q6T4OnH9AQ9VMo4vp9wQ69N31QhAuXT6en8.', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 04:12:06', '2026-11-23 04:12:06', NULL),
(30, 1, 'kharlyvan@gmail.com', NULL, '09057341076', NULL, '$2y$12$.avg.OaKFhKeSPVjrtLx.Ow/WcXshAfplRRuwXpSg76oP9wcOnC56', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 04:14:29', '2026-11-23 04:14:29', NULL),
(31, 2, 'mariesantos123@gmail.com', 'Marie Santos', '09777666547', NULL, '$2y$12$x3hD9JsP3RG54mMhJGK0a.iyqKjfKds7/LvID8H7vj1MXEBCN.bO.', 'official', 'active', '2026-11-23 12:20:35', NULL, '2026-11-23 14:22:03', '2026-11-23 12:20:35', 0, NULL, '2026-11-23 04:20:35', '2026-11-23 06:22:03', NULL),
(32, 2, 'angelojamesbalboa127@gmail.com', 'Mark Devilla', '09757266322', NULL, '$2y$12$KTo/BXkheNGGZZpYWeh2PuOMjhkDzSYyE2gE44UQo.ed3H1KwYYji', 'official', 'active', '2026-11-23 12:27:30', NULL, '2026-11-23 14:03:33', '2026-11-23 14:03:15', 0, NULL, '2026-11-23 04:27:30', '2026-11-23 06:03:33', NULL),
(33, 1, 'lawrenzzzzzzzz@gmail.com', NULL, '09222222222', NULL, '$2y$12$z42Gijbb78lEug8lbW1Yt.TXpoNMMUDWHUQ.T4SRbF12G1mCo0zeS', 'resident', 'deactivated', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 05:49:13', '2026-11-23 05:50:35', '2026-11-23 13:50:35'),
(34, 1, 'rosario@gmail.com', NULL, '09333333333', NULL, '$2y$12$LrjlFM99s9cvjkfDKBZFyOaWJfXV6ETpKO3rGCFFaVt6csAOOQPRS', 'resident', 'deactivated', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 05:58:51', '2026-11-23 05:58:57', '2026-11-23 13:58:57'),
(35, 1, 'lawrenzzzzzzz@gmail.com', NULL, '09333333332', NULL, '$2y$12$LqINnj9jVAJboRtt.Pni4uXQwsg763y2ROzeZ7aEXC8u8jBHO.FDm', 'resident', 'deactivated', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 06:04:17', '2026-11-23 06:04:36', '2026-11-23 14:04:36'),
(36, 1, 'samaniegofaith6@gmail.com', NULL, '09777666545', NULL, '$2y$12$Z/DVqEQzL9JdAggQ7Yym2ulGdRx11ovkIIWXXyBoyI2OFa3YFORtS', 'resident', 'active', '2026-11-23 14:36:03', NULL, '2026-11-23 14:36:09', '2026-11-23 14:36:03', 0, NULL, '2026-11-23 06:36:03', '2026-11-23 06:36:09', NULL),
(37, 2, 'official@ebarangay.local', 'Lawrenz', '09123333333', NULL, '$2y$12$EYMRTqKn6m1bbJwlYXKxr.ojh4ce6NnmzWxYuUz7PjID6MHSDTL.S', 'official', 'active', '2026-11-23 22:37:48', NULL, '2026-11-23 22:39:29', '2026-11-23 22:37:48', 0, NULL, '2026-11-23 14:37:48', '2026-11-23 14:39:29', NULL),
(38, 2, 'treasurer@ebarangay.local', 'Lawrence Rosario', '09123444444', NULL, '$2y$12$WRtQuWDBT6LRKTU5/.LKZuMvFyUFaDTNYNcCNzsQ87z.NzoggAsZu', 'official', 'active', '2026-11-26 18:22:28', NULL, '2026-11-26 18:41:42', '2026-11-26 18:22:28', 0, NULL, '2026-11-26 10:22:28', '2026-11-26 10:41:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_permissions`
--

CREATE TABLE `user_permissions` (
  `user_id` int(11) NOT NULL,
  `permission_code` varchar(64) NOT NULL,
  `granted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user_permissions`
--

INSERT INTO `user_permissions` (`user_id`, `permission_code`, `granted_by`, `created_at`) VALUES
(37, 'projects.manage', 6, '2026-11-23 14:37:48'),
(22, 'budget.manage', 6, '2026-11-26 10:20:38'),
(31, 'budget.manage', 6, '2026-11-26 10:20:38'),
(32, 'budget.manage', 6, '2026-11-26 10:20:38'),
(38, 'budget.manage', 6, '2026-11-26 10:22:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_announcements_type` (`type`),
  ADD KEY `idx_announcements_created` (`created_at`),
  ADD KEY `idx_announcements_created_by` (`created_by`);

--
-- Indexes for table `attendance_records`
--
ALTER TABLE `attendance_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_attendance_records_user_date` (`user_id`,`work_date`),
  ADD KEY `idx_attendance_records_date` (`work_date`),
  ADD KEY `fk_attendance_records_scanned_in_by` (`scanned_in_by`),
  ADD KEY `fk_attendance_records_scanned_out_by` (`scanned_out_by`);

--
-- Indexes for table `barangay_settings`
--
ALTER TABLE `barangay_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_barangay_settings_updated_by` (`updated_by`);

--
-- Indexes for table `blotter_reports`
--
ALTER TABLE `blotter_reports`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_blotter_reports_reference` (`reference_no`),
  ADD KEY `idx_blotter_reports_user_status` (`user_id`,`status`),
  ADD KEY `idx_blotter_reports_resident` (`resident_id`),
  ADD KEY `idx_blotter_reports_created` (`created_at`),
  ADD KEY `idx_blotter_reports_reviewed_by` (`reviewed_by`);

--
-- Indexes for table `budgets`
--
ALTER TABLE `budgets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_budgets_year` (`fiscal_year`),
  ADD KEY `idx_budgets_created_by` (`created_by`);

--
-- Indexes for table `budget_allocations`
--
ALTER TABLE `budget_allocations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_budget_allocations_sector` (`budget_id`,`sector`),
  ADD KEY `idx_budget_allocations_budget` (`budget_id`);

--
-- Indexes for table `document_requests`
--
ALTER TABLE `document_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_document_requests_reference` (`reference_no`),
  ADD KEY `idx_document_requests_user_status` (`user_id`,`status`),
  ADD KEY `idx_document_requests_resident` (`resident_id`),
  ADD KEY `idx_document_requests_type` (`document_type_id`),
  ADD KEY `idx_document_requests_created` (`created_at`),
  ADD KEY `idx_document_requests_reviewed_by` (`reviewed_by`);

--
-- Indexes for table `document_types`
--
ALTER TABLE `document_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_document_types_code` (`code`),
  ADD KEY `idx_document_types_active_sort` (`is_active`,`sort_order`);

--
-- Indexes for table `official_applications`
--
ALTER TABLE `official_applications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `residents`
--
ALTER TABLE `residents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD PRIMARY KEY (`user_id`,`permission_code`),
  ADD KEY `fk_user_permissions_granted_by` (`granted_by`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `attendance_records`
--
ALTER TABLE `attendance_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blotter_reports`
--
ALTER TABLE `blotter_reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `official_applications`
--
ALTER TABLE `official_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `residents`
--
ALTER TABLE `residents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
