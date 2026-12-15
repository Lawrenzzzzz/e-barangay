-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: sql200.byetcluster.com
-- Generation Time: Dec 11, 2026 at 10:37 AM
-- Server version: 11.8.10-MariaDB
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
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
(8, 32, '2026-11-23', '2026-11-23 12:28:33', '2026-11-23 12:28:38', 6, 6, '2026-11-23 04:28:33', '2026-11-23 04:28:38'),
(9, 3, '2026-12-05', '2026-12-05 20:05:55', '2026-12-05 20:06:45', 6, 6, '2026-12-05 12:05:55', '2026-12-05 12:06:45'),
(10, 3, '2026-12-06', '2026-12-06 11:25:39', '2026-12-06 11:25:46', 6, 6, '2026-12-06 03:25:39', '2026-12-06 03:25:46');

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
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(24, NULL, 'email_verification', 'samaniegofaith6@gmail.com', '49639af586e015725734f5ed33c3cad2f9c2b1efb9506319535dd0557fd703f4', '2026-11-23 14:50:54', '2026-11-23 14:36:03', NULL, 0, '180.195.196.59', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-23T14:35:54+08:00\"}', '2026-11-23 06:35:37'),
(25, NULL, 'email_verification', 'klowymargarette@gmail.com', '$2y$12$UNIE8KvIYWMU8Aci8qnQMeU4AnWt8h9SeErXUd9a07K0U00FfBvvq', '2026-11-26 22:52:50', NULL, '2026-11-26 22:45:11', 0, '49.144.43.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\"}', '2026-11-26 14:42:50'),
(26, NULL, 'email_verification', 'klowymargarette@gmail.com', '$2y$12$1dxDJCy6YNmz9fr6iW3P.eg1TSP1Lf6iDiqi1TMkoWhj1PdyfjGY.', '2026-11-26 22:55:11', NULL, '2026-11-26 22:46:47', 1, '49.144.43.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\"}', '2026-11-26 14:45:11'),
(27, NULL, 'email_verification', 'klowymargarette@gmail.com', 'f7a2f6b16cfde65e82e43d3ec3dd2929b0f258eadc1b2c8ce51d313fc1ae975b', '2026-11-26 23:02:19', NULL, NULL, 0, '49.144.43.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-26T22:47:19+08:00\"}', '2026-11-26 14:46:48'),
(28, NULL, 'email_verification', 'clymargarette@gmail.com', '8ef96acd821116498d5994c61f6e076ff15001f5af43289b2c2ef15e2cd785cb', '2026-11-26 23:10:56', '2026-11-26 22:55:59', NULL, 0, '49.144.43.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-26T22:55:56+08:00\"}', '2026-11-26 14:55:37'),
(29, NULL, 'email_verification', 'rosariomark649@gmail.com', '3f8a212e84e042288fae4140ae9a2e8a167b602a5d2a9074ee043a6bc4c7797f', '2026-11-27 02:39:32', '2026-11-27 02:24:45', NULL, 0, '49.144.38.95', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-27T02:24:32+08:00\"}', '2026-11-26 18:24:19'),
(30, NULL, 'email_verification', 'angelojamesbalboa127@gmail.com', '488a68dbbd1a3f313a43b72b819c661529e4048c3c514aab532185c299668f50', '2026-11-27 12:56:30', NULL, NULL, 0, '103.252.34.6', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.5 Mobile/15E148 Safari/604.1', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-27T12:41:30+08:00\"}', '2026-11-27 04:41:11'),
(31, NULL, 'email_verification', 'euann0913@gmail.com', '47a52622f3c4de31bcb44243d765b55a753cf2339a8cf4e13943064f9874dfd6', '2026-11-27 12:57:52', '2026-11-27 12:42:58', NULL, 0, '103.252.34.6', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.5 Mobile/15E148 Safari/604.1', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-27T12:42:52+08:00\"}', '2026-11-27 04:42:41'),
(32, NULL, 'email_verification', 'arnoldsamaniego268@gmail.com', '9cb1a4cec834ef86faf666febf0889a41e44f40b7a79ea38b7ecf9120fcfdd5e', '2026-11-27 13:53:57', '2026-11-27 13:39:24', NULL, 0, '49.144.43.220', 'Mozilla/5.0 (Linux; Android 16; V2333 Build/BP2A.250605.031.A3_NNCS; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/157.0.8103.50 Mobile Safari/537.36 [FB_IAB/FB4A;FBAV/588.1.0.66.98;]', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-11-27T13:38:57+08:00\"}', '2026-11-27 05:38:37'),
(33, NULL, 'email_verification', 'rosariolawrence0@gmail.com', '8de21dd2c981144c21b15a8eabd15292481a0fb4727ad30dd47f33485774e0ff', '2026-12-01 16:17:31', '2026-12-01 16:02:45', NULL, 0, '49.144.35.170', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-12-01T16:02:31+08:00\"}', '2026-12-01 08:02:06'),
(34, 32, 'password_reset', 'angelojamesbalboa127@gmail.com', '041b377d3dd70ba92c6dd99671e9d25f3164be87850b3f9190e5dade08419e65', '2026-12-04 13:40:16', '2026-12-04 13:06:56', NULL, 0, '103.252.34.6', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '{\"purpose\":\"password_reset\"}', '2026-12-04 05:06:28'),
(35, NULL, 'email_verification', 'angelobalboa6@gmail.com', '7b067cdca08ec3070027bac9069bc5ad47160e64559847094d48a68e77367f5e', '2026-12-04 13:48:26', '2026-12-04 13:30:06', NULL, 0, '103.252.34.6', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\",\"verified\":true,\"verified_at\":\"2026-12-04T13:33:26+08:00\"}', '2026-12-04 05:29:20'),
(36, 39, 'password_reset', 'clymargarette@gmail.com', '78ed700581a3a2fb34a27bce4087b8ce61f97e3f27754fa43df66ec449389d5a', '2026-12-04 19:18:17', NULL, '2026-12-04 18:47:36', 0, '49.144.33.215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"password_reset\"}', '2026-12-04 10:44:28'),
(37, 39, 'password_reset', 'clymargarette@gmail.com', '2cb7c5c1d7b6c53428f41a09f54aa848c7bc229bb92603391a193aea07179f65', '2026-12-04 19:21:25', NULL, '2026-12-04 18:50:08', 0, '49.144.33.215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"password_reset\"}', '2026-12-04 10:47:36'),
(38, 39, 'password_reset', 'clymargarette@gmail.com', '09f3eb86015d10f12b43b249e936b7febc1d0aaeda9aae8505f06eee211dd1c4', '2026-12-04 19:23:58', '2026-12-04 18:50:37', NULL, 0, '49.144.33.215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"password_reset\"}', '2026-12-04 10:50:08'),
(39, 39, 'password_reset', 'clymargarette@gmail.com', 'f6bbe793d9af31800b49d0da27945788c1950d7bb52b5be268155e3aeec2830e', '2026-12-06 08:29:17', '2026-12-06 07:55:51', NULL, 0, '49.144.33.215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '{\"purpose\":\"password_reset\"}', '2026-12-05 23:55:23'),
(40, NULL, 'email_verification', '24-72679@g.batstate-u.edu.ph', '$2y$12$CSz0XltpohW/BETF3WT4e.UNbIlKfs8LdiJCnCVHEEBacGh2HaSLa', '2026-12-06 13:43:30', NULL, NULL, 0, '216.247.83.194', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '{\"purpose\":\"signup_email\"}', '2026-12-06 05:29:36');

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
  `reported_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reported_resident_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reported_name` varchar(150) DEFAULT NULL,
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
(5, 'BL-2026-7389', 8, 7, 'Juan Ponce Dela Cruz', 'Bucana, Nasugbu', 'Noise Complaint', 'Napaka-ingay ng videoke', 'resolved', NULL, NULL, 3, '2026-11-04 15:49:37', '2026-11-04 16:11:57', '2026-11-04 07:49:22', '2026-11-04 08:11:57'),
(6, 'BL-2026-0394', 1105, 1104, 'Lawrence Rosario', '144 Fe Street, Barangay 6, Balayan', 'awdaw', 'wadwaawdwadwa', 'resolved', NULL, NULL, 1101, '2026-12-09 01:16:49', '2026-12-09 01:16:59', '2026-12-01 08:03:53', '2026-12-08 17:16:59'),
(7, 'BL-2026-9948', 1106, 1105, 'james inumerable balboa', 'Purok 4 Household #4-118', 'noise', 'maingay sa iskinita', 'resolved', NULL, NULL, 1101, '2026-12-09 01:16:25', '2026-12-09 01:16:42', '2026-12-06 05:44:47', '2026-12-08 17:16:42');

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
(4, 2026, 50010000.00, '2026-11-06 23:59:48', 6, '2026-11-06 15:59:48', '2026-11-20 00:38:18');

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
(25, 4, 'Infrastructure', 10000000.00, 1111111.00, '2026-11-06 16:00:18', '2026-11-10 17:11:38'),
(26, 4, 'Healthcare', 10000000.00, 0.00, '2026-11-06 16:00:18', '2026-11-06 16:00:18'),
(27, 4, 'Education', 10000000.00, 2000000.00, '2026-11-06 16:00:18', '2026-11-20 00:45:47'),
(28, 4, 'Social Services', 10000000.00, 0.00, '2026-11-06 16:00:18', '2026-11-06 16:00:18'),
(29, 4, 'Disaster and P&O', 10000000.00, 0.00, '2026-11-06 16:00:18', '2026-11-06 16:00:18');

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_year_sectors`
--

CREATE TABLE `dashboard_year_sectors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fiscal_year` smallint(5) UNSIGNED NOT NULL,
  `sector` varchar(50) NOT NULL,
  `allocated` decimal(15,2) NOT NULL DEFAULT 0.00,
  `disbursed` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dashboard_year_sectors`
--

INSERT INTO `dashboard_year_sectors` (`id`, `fiscal_year`, `sector`, `allocated`, `disbursed`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 2024, 'Infrastructure', 12000000.00, 12000000.00, 1, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(2, 2024, 'Healthcare', 8000000.00, 8000000.00, 2, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(3, 2024, 'Education', 7000000.00, 7000000.00, 3, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(4, 2024, 'Social Services', 8000000.00, 8000000.00, 4, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(5, 2024, 'Disaster and P&O', 5000000.00, 5000000.00, 5, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(6, 2025, 'Infrastructure', 13500000.00, 11475000.00, 1, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(7, 2025, 'Healthcare', 9000000.00, 7650000.00, 2, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(8, 2025, 'Education', 8000000.00, 6800000.00, 3, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(9, 2025, 'Social Services', 9000000.00, 7650000.00, 4, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(10, 2025, 'Disaster and P&O', 5500000.00, 4675000.00, 5, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(11, 2026, 'Infrastructure', 15000000.00, 9600000.00, 1, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(12, 2026, 'Healthcare', 10000000.00, 6400000.00, 2, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(13, 2026, 'Education', 9000000.00, 5760000.00, 3, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(14, 2026, 'Social Services', 10000000.00, 6400000.00, 4, '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(15, 2026, 'Disaster and P&O', 6000000.00, 3840000.00, 5, '2026-11-26 17:38:06', '2026-11-26 17:38:06');

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_year_stats`
--

CREATE TABLE `dashboard_year_stats` (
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
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dashboard_year_stats`
--

INSERT INTO `dashboard_year_stats` (`fiscal_year`, `total_budget`, `disbursed`, `utilization`, `residents_total`, `new_this_month`, `voters`, `voter_pct`, `male`, `female`, `male_pct`, `female_pct`, `age_0_17`, `age_18_34`, `age_35_59`, `age_60_plus`, `blotter_total`, `blotter_resolved`, `blotter_resolved_rate`, `population_labels`, `population_data`, `created_at`, `updated_at`) VALUES
(2024, 40000000.00, 40000000.00, 100.00, 12480, 96, 8736, 70.00, 6110, 6370, 49.00, 51.00, 2870, 3640, 4150, 1820, 320, 288, 90.00, '[\"2021\",\"2022\",\"2023\",\"2024\"]', '[11420,11760,12105,12480]', '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(2025, 45000000.00, 38250000.00, 85.00, 13120, 112, 9456, 72.10, 6420, 6700, 48.90, 51.10, 2960, 3820, 4360, 1980, 372, 330, 88.70, '[\"2022\",\"2023\",\"2024\",\"2025\"]', '[11760,12105,12480,13120]', '2026-11-26 17:38:06', '2026-11-26 17:38:06'),
(2026, 50000000.00, 32000000.00, 64.00, 13640, 124, 9960, 73.00, 6680, 6960, 49.00, 51.00, 3020, 3950, 4520, 2150, 410, 361, 88.00, '[\"2023\",\"2024\",\"2025\",\"2026\"]', '[12105,12480,13120,13640]', '2026-11-26 17:38:06', '2026-11-26 17:38:06');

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
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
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
(0, 'BI-2026-6125', 36, 24, 2, 'Chumchum Samaniego', 'BSG-00036', 'Hahaha street', '123', 'Scholarship', 50.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-23 06:38:12', '2026-11-23 06:38:12'),
(6, 'BI-2026-8663', 8, 7, 1, 'Juan Ponce Dela Cruz', 'BSG-00008', 'Bucana, Nasugbu', '122', 'I am opening a business', 50.00, 'released', NULL, 3, '2026-11-04 14:45:58', '2026-11-04 15:12:50', '2026-11-04 06:23:54', '2026-11-04 07:12:50'),
(11, 'BI-2026-5225', 8, 7, 1, 'Juan Ponce Dela Cruz', 'BSG-00008', 'Bucana, Nasugbu', '122', 'awdwa', 50.00, 'released', NULL, 3, '2026-11-05 14:35:14', '2026-11-05 14:35:27', '2026-11-05 06:13:22', '2026-11-05 06:35:27'),
(12, 'BI-2026-9965', 8, 7, 2, 'Juan Ponce Dela Cruz', 'BSG-00008', 'Bucana, Nasugbu', '122', 'awdwa', 0.00, 'released', NULL, 3, '2026-11-05 14:14:49', '2026-11-05 14:15:18', '2026-11-05 06:14:14', '2026-11-05 06:15:18'),
(13, 'BI-2026-4227', 1105, 1104, 2, 'Lawrence Rosario', 'BSG-01105', '144 Fe Street, Barangay 6, Balayan', 'HH-123', 'Scholarship Purpose', 50.00, 'ready', NULL, 3, '2026-12-05 21:56:22', NULL, '2026-12-01 08:11:43', '2026-12-05 13:56:26'),
(14, 'BI-2026-6427', 1105, 1104, 1, 'Lawrence Rosario', 'BSG-01105', '144 Fe Street, Barangay 6, Balayan', 'HH-123', 'Employment Requirement', 50.00, 'rejected', NULL, 3, '2026-12-05 21:53:43', NULL, '2026-12-01 08:12:11', '2026-12-05 13:53:43'),
(15, 'BI-2026-9925', 1105, 1104, 3, 'Lawrence Rosario', 'BSG-01105', '144 Fe Street, Barangay 6, Balayan', 'HH-123', 'Licensing and Permits', 40.00, 'released', NULL, 3, '2026-12-04 13:05:43', '2026-12-05 21:56:34', '2026-12-01 08:13:20', '2026-12-05 13:56:34'),
(16, 'BI-2026-8209', 1106, 1105, 2, 'james inumerable balboa', 'BSG-01106', 'Purok 4 Household #4-118', '12', 'educational assistance', 50.00, 'ready', NULL, 3, '2026-12-04 13:42:13', NULL, '2026-12-04 05:41:30', '2026-12-04 05:43:18'),
(17, 'BI-2026-2141', 39, 25, 1, 'Cly Margarette', 'BSG-00039', 'purok 1', 'HH-0058', 'for sickret', 50.00, 'released', NULL, 3, '2026-12-05 21:53:34', '2026-12-05 21:56:46', '2026-12-04 10:57:38', '2026-12-05 13:56:46'),
(18, 'BI-2026-6724', 1106, 1105, 2, 'james inumerable balboa', 'BSG-01106', 'Purok 4 Household #4-118', '12', 'scholarship', 50.00, 'rejected', NULL, 3, '2026-12-06 14:17:50', NULL, '2026-12-06 05:45:19', '2026-12-06 06:17:50'),
(19, 'BI-2026-2510', 8, 7, 2, 'Lawrence Rosario', 'BSG-00008', 'Bucana, Nasugbu', '122', 'Scholarship', 0.00, 'pending', NULL, NULL, NULL, NULL, '2026-12-08 17:45:10', '2026-12-08 17:45:10');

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
(1, 'clearance', 'Barangay Clearance', 'Proof of good standing, usually required for work and permits.', 50.00, 2, 1, 1, '2026-11-03 02:09:27', '2026-11-10 04:47:52'),
(2, 'indigency', 'Certificate of Indigency', 'Confirms your household qualifies for free assistance and fee waivers.', 0.00, 1, 1, 2, '2026-11-03 02:09:27', '2026-12-06 06:19:33'),
(3, 'residency', 'Certificate of Residency', 'Confirms that you live in the barangay.', 40.00, 0, 1, 3, '2026-11-03 02:09:27', '2026-11-10 04:48:17');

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
(13, 38, 'Barangay Treasurer', 'EMP-0038', 'approved', NULL, 6, '2026-11-26 18:22:28', '2026-11-26 10:22:28', '2026-11-26 10:22:28'),
(14, 1101, 'Barangay Secretary', 'EMP-1101', 'approved', NULL, 6, '2026-11-27 02:16:50', '2026-11-26 18:16:50', '2026-11-26 18:16:50');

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
(5, 6, 8, 3, 'secretary@ebarangay.local', 'cash', 'CASH-20261104-319018', 50.00, 'received', '2026-11-04 15:12:50', '2026-11-04 07:12:50', '2026-11-04 07:12:50'),
(6, 11, 8, 3, 'secretary@ebarangay.local', 'cash', 'CASH-20261105-955237', 50.00, 'received', '2026-11-05 14:35:27', '2026-11-05 06:35:27', '2026-11-05 06:35:27'),
(0, 15, 1105, 3, 'Secretary', 'online', '121331313', 40.00, 'received', '2026-12-05 21:56:34', '2026-12-05 13:56:34', '2026-12-05 13:56:34'),
(0, 17, 39, 3, 'Secretary', 'cash', 'CASH-20261205-005618', 50.00, 'received', '2026-12-05 21:56:46', '2026-12-05 13:56:46', '2026-12-05 13:56:46');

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
  `report_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`report_data`)),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `title`, `sector`, `description`, `budget`, `status`, `progress`, `start_date`, `target_date`, `report_data`, `created_by`, `created_at`, `updated_at`) VALUES
(4, 'Educational Assistance', 'Education', 'We will be giving a educational assistance for colleges, jhs, shs, elementary', 500000.00, 'completed', 100, NULL, NULL, NULL, 6, '2026-11-09 06:00:03', '2026-11-09 06:01:02'),
(5, 'Educational Assistance', 'Education', 'We will be giving educational assistance', 500000.00, 'completed', 100, NULL, NULL, NULL, 6, '2026-11-09 06:01:56', '2026-11-09 06:08:18'),
(6, 'awdwa', 'Infrastructure', 'awdwa', 1111111.00, 'completed', 100, 'awdwa', 'awdaw', '{\"province\":\"Batangas\",\"municipality\":\"Nasugbu\",\"barangay\":\"Barangay Bucana\",\"location\":\"awdwa\",\"category\":\"Infrastructure Development\",\"contractor\":\"awdwa\",\"description\":\"wdwa\",\"objectives\":\"awdwad\",\"total_budget\":\"1111111\",\"fund_source\":\"Municipal Fund\",\"challenges\":\"awdaw\",\"actions\":\"awdaw\",\"recommendations\":\"awdwa\",\"prepared_by\":\"awdwa\",\"reviewed_by\":\"awdwa\",\"approved_by\":\"wadwa\",\"date\":\"10/06/2027\"}', 6, '2026-11-10 13:58:01', '2026-11-10 17:11:38'),
(7, 'awdwa', 'Education', 'awdwa', 1000000.00, 'completed', 100, '11/20/2026', '11/30/2026', '{\"province\":\"Batangas\",\"municipality\":\"Nasugbu\",\"barangay\":\"Barangay Bucana\",\"location\":\"miralles\",\"category\":\"Education\",\"contractor\":\"discaya\",\"description\":\"nothing\",\"objectives\":\"nothing\",\"total_budget\":\"1000000\",\"fund_source\":\"Barangay Fund\",\"challenges\":\"secret\",\"actions\":\"secret\",\"recommendations\":\"wala\",\"prepared_by\":\"wla\",\"reviewed_by\":\"wala\",\"approved_by\":\"wala\",\"date\":\"11/20/2026\"}', 6, '2026-11-10 17:16:45', '2026-11-20 00:45:47'),
(8, 'awdawawdwadwa', 'Health', 'awddwadwa', 111111.00, 'planned', 0, NULL, NULL, NULL, 6, '2026-11-12 06:08:50', '2026-11-12 06:08:50'),
(0, 'Bridge', 'Infrastructure', 'Fixing the bridge', 1000000.00, 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:40:40', '2026-11-20 00:40:40'),
(0, 'Bridge', 'Infrastructure', 'Fixing the bridge', 1000000.00, 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:40:53', '2026-11-20 00:40:53'),
(0, 'Bridge', 'Infrastructure', 'Fixing the bridge', 500.00, 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:41:11', '2026-11-20 00:41:11'),
(0, 'Bridge', 'Infrastructure', 'Fixing the bridge', 500.00, 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:42:12', '2026-11-20 00:42:12'),
(0, 'Brgy Hall', 'Infrastructure', 'pinturahan', 10000.00, 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 00:59:53', '2026-11-20 00:59:53'),
(0, 'CR sa brgy hall', 'Infrastructure', 'aayusin', 10000.00, 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 01:01:39', '2026-11-20 01:01:39'),
(0, 'patubig', 'Infrastructure', 'g', 10000.00, 'planned', 0, NULL, NULL, NULL, 6, '2026-11-20 05:45:45', '2026-11-20 05:45:45');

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
(24, 'payments', 'Payments Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 3, '2026-11-26 22:32:36', '[{\"reference_no\":\"CASH-20261104-319018\",\"request_reference\":\"BI-2026-8663\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-04 15:12:50\",\"status_label\":\"Received\"},{\"reference_no\":\"CASH-20261105-955237\",\"request_reference\":\"BI-2026-5225\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-05 14:35:27\",\"status_label\":\"Received\"}]', '2026-11-26 14:32:35'),
(25, 'residents', 'Residents Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 38, '2026-11-27 01:10:29', '[{\"resident_code\":\"BSG-00028\",\"first_name\":\"Keith Lheonard\",\"middle_name\":\"\",\"last_name\":\"Aldea\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2009-11-01\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00030\",\"first_name\":\"Kharl Yvan\",\"middle_name\":\"Avena\",\"last_name\":\"Aronzado\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2005-10-07\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00029\",\"first_name\":\"Bianca Ysabelle\",\"middle_name\":\"\",\"last_name\":\"Avena\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2004-06-02\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00006\",\"first_name\":\"Choi\",\"middle_name\":\"\",\"last_name\":\"Batumbakal\",\"suffix\":\"\",\"address_line\":\"Barangay San Isidro\",\"birth_date\":\"\",\"sex\":\"\",\"civil_status\":\"\"},{\"resident_code\":\"BSG-00027\",\"first_name\":\"Clouie Margarette\",\"middle_name\":\"Aldea\",\"last_name\":\"Bendicio\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2000-10-14\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00008\",\"first_name\":\"Lawrence\",\"middle_name\":\"\",\"last_name\":\"Rosario\",\"suffix\":\"\",\"address_line\":\"Bucana, Nasugbu\",\"birth_date\":\"2006-04-27\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00036\",\"first_name\":\"Chumchum\",\"middle_name\":\"\",\"last_name\":\"Samaniego\",\"suffix\":\"\",\"address_line\":\"Hahaha street\",\"birth_date\":\"2005-12-21\",\"sex\":\"female\",\"civil_status\":\"single\"}]', '2026-11-26 17:10:29'),
(101, 'budget', 'Budget and Population Report 2024', 2024, 'Barangay Bucana', 'Nasugbu', 'Chairman', NULL, '2024-12-20 09:00:00', '[{\"sector\":\"Infrastructure\",\"allocated\":\"₱12,000,000\",\"disbursed\":\"₱12,000,000\",\"utilization\":\"100.0%\"},{\"sector\":\"Healthcare\",\"allocated\":\"₱8,000,000\",\"disbursed\":\"₱8,000,000\",\"utilization\":\"100.0%\"},{\"sector\":\"Education\",\"allocated\":\"₱7,000,000\",\"disbursed\":\"₱7,000,000\",\"utilization\":\"100.0%\"},{\"sector\":\"Social Services\",\"allocated\":\"₱8,000,000\",\"disbursed\":\"₱8,000,000\",\"utilization\":\"100.0%\"},{\"sector\":\"Disaster and P&O\",\"allocated\":\"₱5,000,000\",\"disbursed\":\"₱5,000,000\",\"utilization\":\"100.0%\"},{\"sector\":\"TOTAL\",\"allocated\":\"₱40,000,000\",\"disbursed\":\"₱40,000,000\",\"utilization\":\"100.0%\"},{\"sector\":\"Residents\",\"allocated\":\"12,480\",\"disbursed\":\"8,736 voters\",\"utilization\":\"70.0%\"},{\"sector\":\"Age 0-17\",\"allocated\":\"2,870\",\"disbursed\":\"23.0%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 18-34\",\"allocated\":\"3,640\",\"disbursed\":\"29.2%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 35-59\",\"allocated\":\"4,150\",\"disbursed\":\"33.3%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 60+\",\"allocated\":\"1,820\",\"disbursed\":\"14.6%\",\"utilization\":\"of residents\"}]', '2026-11-26 17:48:29'),
(102, 'budget', 'Budget and Population Report 2025', 2025, 'Barangay Bucana', 'Nasugbu', 'Chairman', NULL, '2025-12-20 09:00:00', '[{\"sector\":\"Infrastructure\",\"allocated\":\"₱13,500,000\",\"disbursed\":\"₱11,475,000\",\"utilization\":\"85.0%\"},{\"sector\":\"Healthcare\",\"allocated\":\"₱9,000,000\",\"disbursed\":\"₱7,650,000\",\"utilization\":\"85.0%\"},{\"sector\":\"Education\",\"allocated\":\"₱8,000,000\",\"disbursed\":\"₱6,800,000\",\"utilization\":\"85.0%\"},{\"sector\":\"Social Services\",\"allocated\":\"₱9,000,000\",\"disbursed\":\"₱7,650,000\",\"utilization\":\"85.0%\"},{\"sector\":\"Disaster and P&O\",\"allocated\":\"₱5,500,000\",\"disbursed\":\"₱4,675,000\",\"utilization\":\"85.0%\"},{\"sector\":\"TOTAL\",\"allocated\":\"₱45,000,000\",\"disbursed\":\"₱38,250,000\",\"utilization\":\"85.0%\"},{\"sector\":\"Residents\",\"allocated\":\"13,120\",\"disbursed\":\"9,456 voters\",\"utilization\":\"72.1%\"},{\"sector\":\"Age 0-17\",\"allocated\":\"2,960\",\"disbursed\":\"22.6%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 18-34\",\"allocated\":\"3,820\",\"disbursed\":\"29.1%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 35-59\",\"allocated\":\"4,360\",\"disbursed\":\"33.2%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 60+\",\"allocated\":\"1,980\",\"disbursed\":\"15.1%\",\"utilization\":\"of residents\"}]', '2026-11-26 17:48:29'),
(103, 'budget', 'Budget and Population Report 2026', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', NULL, '2026-11-27 09:00:00', '[{\"sector\":\"Infrastructure\",\"allocated\":\"₱15,000,000\",\"disbursed\":\"₱9,600,000\",\"utilization\":\"64.0%\"},{\"sector\":\"Healthcare\",\"allocated\":\"₱10,000,000\",\"disbursed\":\"₱6,400,000\",\"utilization\":\"64.0%\"},{\"sector\":\"Education\",\"allocated\":\"₱9,000,000\",\"disbursed\":\"₱5,760,000\",\"utilization\":\"64.0%\"},{\"sector\":\"Social Services\",\"allocated\":\"₱10,000,000\",\"disbursed\":\"₱6,400,000\",\"utilization\":\"64.0%\"},{\"sector\":\"Disaster and P&O\",\"allocated\":\"₱6,000,000\",\"disbursed\":\"₱3,840,000\",\"utilization\":\"64.0%\"},{\"sector\":\"TOTAL\",\"allocated\":\"₱50,000,000\",\"disbursed\":\"₱32,000,000\",\"utilization\":\"64.0%\"},{\"sector\":\"Residents\",\"allocated\":\"13,640\",\"disbursed\":\"9,960 voters\",\"utilization\":\"73.0%\"},{\"sector\":\"Age 0-17\",\"allocated\":\"3,020\",\"disbursed\":\"22.1%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 18-34\",\"allocated\":\"3,950\",\"disbursed\":\"29.0%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 35-59\",\"allocated\":\"4,520\",\"disbursed\":\"33.1%\",\"utilization\":\"of residents\"},{\"sector\":\"Age 60+\",\"allocated\":\"2,150\",\"disbursed\":\"15.8%\",\"utilization\":\"of residents\"}]', '2026-11-26 17:48:29');
INSERT INTO `reports` (`id`, `report_type`, `title`, `report_year`, `barangay_name`, `municipality`, `chairman_name`, `generated_by`, `generated_at`, `data`, `created_at`) VALUES
(104, 'residents', 'Residents Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 3, '2026-11-27 02:03:26', '[{\"resident_code\":\"BSG-00028\",\"first_name\":\"Keith Lheonard\",\"middle_name\":\"\",\"last_name\":\"Aldea\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2009-11-01\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S020\",\"first_name\":\"Imelda\",\"middle_name\":\"\",\"last_name\":\"Alvarez\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"2022-08-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S040\",\"first_name\":\"Imelda\",\"middle_name\":\"\",\"last_name\":\"Alvarez\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"2006-04-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S060\",\"first_name\":\"Imelda\",\"middle_name\":\"\",\"last_name\":\"Alvarez\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"1982-12-01\",\"sex\":\"female\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S080\",\"first_name\":\"Imelda\",\"middle_name\":\"\",\"last_name\":\"Alvarez\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"1986-08-01\",\"sex\":\"female\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S100\",\"first_name\":\"Imelda\",\"middle_name\":\"\",\"last_name\":\"Alvarez\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"1949-04-01\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-00030\",\"first_name\":\"Kharl Yvan\",\"middle_name\":\"Avena\",\"last_name\":\"Aronzado\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2005-10-07\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00029\",\"first_name\":\"Bianca Ysabelle\",\"middle_name\":\"\",\"last_name\":\"Avena\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2004-06-02\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00006\",\"first_name\":\"Choi\",\"middle_name\":\"\",\"last_name\":\"Batumbakal\",\"suffix\":\"\",\"address_line\":\"Barangay San Isidro\",\"birth_date\":\"\",\"sex\":\"\",\"civil_status\":\"\"},{\"resident_code\":\"BSG-S017\",\"first_name\":\"Daniel\",\"middle_name\":\"\",\"last_name\":\"Bautista\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"2025-05-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S037\",\"first_name\":\"Daniel\",\"middle_name\":\"\",\"last_name\":\"Bautista\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"1993-01-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S057\",\"first_name\":\"Daniel\",\"middle_name\":\"\",\"last_name\":\"Bautista\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"1985-09-08\",\"sex\":\"male\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S077\",\"first_name\":\"Daniel\",\"middle_name\":\"\",\"last_name\":\"Bautista\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"1989-05-08\",\"sex\":\"male\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S097\",\"first_name\":\"Daniel\",\"middle_name\":\"\",\"last_name\":\"Bautista\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"1952-01-08\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-00027\",\"first_name\":\"Clouie Margarette\",\"middle_name\":\"Aldea\",\"last_name\":\"Bendicio\",\"suffix\":\"\",\"address_line\":\"Purok 1A\",\"birth_date\":\"2000-10-14\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S019\",\"first_name\":\"Roberto\",\"middle_name\":\"\",\"last_name\":\"Castillo\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"2023-07-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S039\",\"first_name\":\"Roberto\",\"middle_name\":\"\",\"last_name\":\"Castillo\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"2007-03-22\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S059\",\"first_name\":\"Roberto\",\"middle_name\":\"\",\"last_name\":\"Castillo\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"1983-11-22\",\"sex\":\"male\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S079\",\"first_name\":\"Roberto\",\"middle_name\":\"\",\"last_name\":\"Castillo\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"1987-07-22\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S099\",\"first_name\":\"Roberto\",\"middle_name\":\"\",\"last_name\":\"Castillo\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"1950-03-22\",\"sex\":\"male\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S001\",\"first_name\":\"Juan\",\"middle_name\":\"\",\"last_name\":\"Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"2025-01-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S021\",\"first_name\":\"Juan\",\"middle_name\":\"\",\"last_name\":\"Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"2021-09-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S041\",\"first_name\":\"Juan\",\"middle_name\":\"\",\"last_name\":\"Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"2005-05-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S061\",\"first_name\":\"Juan\",\"middle_name\":\"\",\"last_name\":\"Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"1981-01-08\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S081\",\"first_name\":\"Juan\",\"middle_name\":\"\",\"last_name\":\"Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"1985-09-08\",\"sex\":\"male\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S011\",\"first_name\":\"Antonio\",\"middle_name\":\"\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"2015-11-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S031\",\"first_name\":\"Antonio\",\"middle_name\":\"\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"1999-07-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S051\",\"first_name\":\"Antonio\",\"middle_name\":\"\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"1995-03-22\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S071\",\"first_name\":\"Antonio\",\"middle_name\":\"\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"1971-11-22\",\"sex\":\"male\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S091\",\"first_name\":\"Antonio\",\"middle_name\":\"\",\"last_name\":\"Dela Cruz\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"1958-07-22\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S013\",\"first_name\":\"Andres\",\"middle_name\":\"\",\"last_name\":\"Flores\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"2013-01-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S033\",\"first_name\":\"Andres\",\"middle_name\":\"\",\"last_name\":\"Flores\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"1997-09-08\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S053\",\"first_name\":\"Andres\",\"middle_name\":\"\",\"last_name\":\"Flores\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"1989-05-08\",\"sex\":\"male\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S073\",\"first_name\":\"Andres\",\"middle_name\":\"\",\"last_name\":\"Flores\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"1969-01-08\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S093\",\"first_name\":\"Andres\",\"middle_name\":\"\",\"last_name\":\"Flores\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"1956-09-08\",\"sex\":\"male\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S004\",\"first_name\":\"Ana\",\"middle_name\":\"\",\"last_name\":\"Garcia\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"2022-04-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S024\",\"first_name\":\"Ana\",\"middle_name\":\"\",\"last_name\":\"Garcia\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"2006-12-01\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S044\",\"first_name\":\"Ana\",\"middle_name\":\"\",\"last_name\":\"Garcia\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"2002-08-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S064\",\"first_name\":\"Ana\",\"middle_name\":\"\",\"last_name\":\"Garcia\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"1978-04-01\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S084\",\"first_name\":\"Ana\",\"middle_name\":\"\",\"last_name\":\"Garcia\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"1982-12-01\",\"sex\":\"female\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S016\",\"first_name\":\"Marisol\",\"middle_name\":\"\",\"last_name\":\"Gomez\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"2010-04-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S036\",\"first_name\":\"Marisol\",\"middle_name\":\"\",\"last_name\":\"Gomez\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"1994-12-01\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S056\",\"first_name\":\"Marisol\",\"middle_name\":\"\",\"last_name\":\"Gomez\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"1986-08-01\",\"sex\":\"female\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S076\",\"first_name\":\"Marisol\",\"middle_name\":\"\",\"last_name\":\"Gomez\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"1990-04-01\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S096\",\"first_name\":\"Marisol\",\"middle_name\":\"\",\"last_name\":\"Gomez\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"1953-12-01\",\"sex\":\"female\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S007\",\"first_name\":\"Carlos\",\"middle_name\":\"\",\"last_name\":\"Hernandez\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"2019-07-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S027\",\"first_name\":\"Carlos\",\"middle_name\":\"\",\"last_name\":\"Hernandez\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"2003-03-22\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S047\",\"first_name\":\"Carlos\",\"middle_name\":\"\",\"last_name\":\"Hernandez\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"1999-11-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S067\",\"first_name\":\"Carlos\",\"middle_name\":\"\",\"last_name\":\"Hernandez\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"1975-07-22\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S087\",\"first_name\":\"Carlos\",\"middle_name\":\"\",\"last_name\":\"Hernandez\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"1962-03-22\",\"sex\":\"male\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S006\",\"first_name\":\"Luz\",\"middle_name\":\"\",\"last_name\":\"Lopez\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"2020-06-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S026\",\"first_name\":\"Luz\",\"middle_name\":\"\",\"last_name\":\"Lopez\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"2004-02-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S046\",\"first_name\":\"Luz\",\"middle_name\":\"\",\"last_name\":\"Lopez\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"2000-10-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S066\",\"first_name\":\"Luz\",\"middle_name\":\"\",\"last_name\":\"Lopez\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"1976-06-15\",\"sex\":\"female\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S086\",\"first_name\":\"Luz\",\"middle_name\":\"\",\"last_name\":\"Lopez\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"1963-02-15\",\"sex\":\"female\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S005\",\"first_name\":\"Pedro\",\"middle_name\":\"\",\"last_name\":\"Martinez\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"2021-05-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S025\",\"first_name\":\"Pedro\",\"middle_name\":\"\",\"last_name\":\"Martinez\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"2005-01-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S045\",\"first_name\":\"Pedro\",\"middle_name\":\"\",\"last_name\":\"Martinez\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"2001-09-08\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S065\",\"first_name\":\"Pedro\",\"middle_name\":\"\",\"last_name\":\"Martinez\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"1977-05-08\",\"sex\":\"male\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S085\",\"first_name\":\"Pedro\",\"middle_name\":\"\",\"last_name\":\"Martinez\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"1964-01-08\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S012\",\"first_name\":\"Cristina\",\"middle_name\":\"\",\"last_name\":\"Mendoza\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"2014-12-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S032\",\"first_name\":\"Cristina\",\"middle_name\":\"\",\"last_name\":\"Mendoza\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"1998-08-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S052\",\"first_name\":\"Cristina\",\"middle_name\":\"\",\"last_name\":\"Mendoza\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"1990-04-01\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S072\",\"first_name\":\"Cristina\",\"middle_name\":\"\",\"last_name\":\"Mendoza\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"1970-12-01\",\"sex\":\"female\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S092\",\"first_name\":\"Cristina\",\"middle_name\":\"\",\"last_name\":\"Mendoza\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"1957-08-01\",\"sex\":\"female\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S014\",\"first_name\":\"Corazon\",\"middle_name\":\"\",\"last_name\":\"Navarro\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"2012-02-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S034\",\"first_name\":\"Corazon\",\"middle_name\":\"\",\"last_name\":\"Navarro\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"1996-10-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S054\",\"first_name\":\"Corazon\",\"middle_name\":\"\",\"last_name\":\"Navarro\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"1988-06-15\",\"sex\":\"female\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S074\",\"first_name\":\"Corazon\",\"middle_name\":\"\",\"last_name\":\"Navarro\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"1968-02-15\",\"sex\":\"female\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S094\",\"first_name\":\"Corazon\",\"middle_name\":\"\",\"last_name\":\"Navarro\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"1955-10-15\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S008\",\"first_name\":\"Rosa\",\"middle_name\":\"\",\"last_name\":\"Perez\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"2018-08-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S028\",\"first_name\":\"Rosa\",\"middle_name\":\"\",\"last_name\":\"Perez\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"2002-04-01\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S048\",\"first_name\":\"Rosa\",\"middle_name\":\"\",\"last_name\":\"Perez\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"1998-12-01\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S068\",\"first_name\":\"Rosa\",\"middle_name\":\"\",\"last_name\":\"Perez\",\"suffix\":\"\",\"address_line\":\"Purok 4, Bucana, Nasugbu\",\"birth_date\":\"1974-08-01\",\"sex\":\"female\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S088\",\"first_name\":\"Rosa\",\"middle_name\":\"\",\"last_name\":\"Perez\",\"suffix\":\"\",\"address_line\":\"Purok 8, Bucana, Nasugbu\",\"birth_date\":\"1961-04-01\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S009\",\"first_name\":\"Miguel\",\"middle_name\":\"\",\"last_name\":\"Ramos\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"2017-09-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S029\",\"first_name\":\"Miguel\",\"middle_name\":\"\",\"last_name\":\"Ramos\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"2001-05-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S049\",\"first_name\":\"Miguel\",\"middle_name\":\"\",\"last_name\":\"Ramos\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"1997-01-08\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S069\",\"first_name\":\"Miguel\",\"middle_name\":\"\",\"last_name\":\"Ramos\",\"suffix\":\"\",\"address_line\":\"Purok 5, Bucana, Nasugbu\",\"birth_date\":\"1973-09-08\",\"sex\":\"male\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S089\",\"first_name\":\"Miguel\",\"middle_name\":\"\",\"last_name\":\"Ramos\",\"suffix\":\"\",\"address_line\":\"Purok 1, Bucana, Nasugbu\",\"birth_date\":\"1960-05-08\",\"sex\":\"male\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S003\",\"first_name\":\"Jose\",\"middle_name\":\"\",\"last_name\":\"Reyes\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"2023-03-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S023\",\"first_name\":\"Jose\",\"middle_name\":\"\",\"last_name\":\"Reyes\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"2007-11-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S043\",\"first_name\":\"Jose\",\"middle_name\":\"\",\"last_name\":\"Reyes\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"2003-07-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S063\",\"first_name\":\"Jose\",\"middle_name\":\"\",\"last_name\":\"Reyes\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"1979-03-22\",\"sex\":\"male\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S083\",\"first_name\":\"Jose\",\"middle_name\":\"\",\"last_name\":\"Reyes\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"1983-11-22\",\"sex\":\"male\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S015\",\"first_name\":\"Ricardo\",\"middle_name\":\"\",\"last_name\":\"Rivera\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"2011-03-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S035\",\"first_name\":\"Ricardo\",\"middle_name\":\"\",\"last_name\":\"Rivera\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"1995-11-22\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S055\",\"first_name\":\"Ricardo\",\"middle_name\":\"\",\"last_name\":\"Rivera\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"1987-07-22\",\"sex\":\"male\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S075\",\"first_name\":\"Ricardo\",\"middle_name\":\"\",\"last_name\":\"Rivera\",\"suffix\":\"\",\"address_line\":\"Purok 3, Bucana, Nasugbu\",\"birth_date\":\"1967-03-22\",\"sex\":\"male\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S095\",\"first_name\":\"Ricardo\",\"middle_name\":\"\",\"last_name\":\"Rivera\",\"suffix\":\"\",\"address_line\":\"Purok 7, Bucana, Nasugbu\",\"birth_date\":\"1954-11-22\",\"sex\":\"male\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-00008\",\"first_name\":\"Lawrence\",\"middle_name\":\"\",\"last_name\":\"Rosario\",\"suffix\":\"\",\"address_line\":\"Bucana, Nasugbu\",\"birth_date\":\"2006-04-27\",\"sex\":\"male\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-00036\",\"first_name\":\"Chumchum\",\"middle_name\":\"\",\"last_name\":\"Samaniego\",\"suffix\":\"\",\"address_line\":\"Hahaha street\",\"birth_date\":\"2005-12-21\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S002\",\"first_name\":\"Maria\",\"middle_name\":\"\",\"last_name\":\"Santos\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"2024-02-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S022\",\"first_name\":\"Maria\",\"middle_name\":\"\",\"last_name\":\"Santos\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"2020-10-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S042\",\"first_name\":\"Maria\",\"middle_name\":\"\",\"last_name\":\"Santos\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"2004-06-15\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S062\",\"first_name\":\"Maria\",\"middle_name\":\"\",\"last_name\":\"Santos\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"1980-02-15\",\"sex\":\"female\",\"civil_status\":\"widowed\"},{\"resident_code\":\"BSG-S082\",\"first_name\":\"Maria\",\"middle_name\":\"\",\"last_name\":\"Santos\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"1984-10-15\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S010\",\"first_name\":\"Teresa\",\"middle_name\":\"\",\"last_name\":\"Torres\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"2016-10-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S030\",\"first_name\":\"Teresa\",\"middle_name\":\"\",\"last_name\":\"Torres\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"2000-06-15\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S050\",\"first_name\":\"Teresa\",\"middle_name\":\"\",\"last_name\":\"Torres\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"1996-02-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S070\",\"first_name\":\"Teresa\",\"middle_name\":\"\",\"last_name\":\"Torres\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"1972-10-15\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S090\",\"first_name\":\"Teresa\",\"middle_name\":\"\",\"last_name\":\"Torres\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"1959-06-15\",\"sex\":\"female\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S018\",\"first_name\":\"Erlinda\",\"middle_name\":\"\",\"last_name\":\"Vargas\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"2024-06-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S038\",\"first_name\":\"Erlinda\",\"middle_name\":\"\",\"last_name\":\"Vargas\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"1992-02-15\",\"sex\":\"female\",\"civil_status\":\"single\"},{\"resident_code\":\"BSG-S058\",\"first_name\":\"Erlinda\",\"middle_name\":\"\",\"last_name\":\"Vargas\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"1984-10-15\",\"sex\":\"female\",\"civil_status\":\"married\"},{\"resident_code\":\"BSG-S078\",\"first_name\":\"Erlinda\",\"middle_name\":\"\",\"last_name\":\"Vargas\",\"suffix\":\"\",\"address_line\":\"Purok 6, Bucana, Nasugbu\",\"birth_date\":\"1988-06-15\",\"sex\":\"female\",\"civil_status\":\"separated\"},{\"resident_code\":\"BSG-S098\",\"first_name\":\"Erlinda\",\"middle_name\":\"\",\"last_name\":\"Vargas\",\"suffix\":\"\",\"address_line\":\"Purok 2, Bucana, Nasugbu\",\"birth_date\":\"1951-02-15\",\"sex\":\"female\",\"civil_status\":\"widowed\"}]', '2026-11-26 18:03:26');
INSERT INTO `reports` (`id`, `report_type`, `title`, `report_year`, `barangay_name`, `municipality`, `chairman_name`, `generated_by`, `generated_at`, `data`, `created_at`) VALUES
(105, 'payments', 'Payments Report', 2026, 'Barangay Bucana', 'Nasugbu', 'Chairman', 6, '2026-12-04 13:08:48', '[{\"reference_no\":\"CASH-20261104-319018\",\"request_reference\":\"BI-2026-8663\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-04 15:12:50\",\"status_label\":\"Received\"},{\"reference_no\":\"CASH-20261105-955237\",\"request_reference\":\"BI-2026-5225\",\"payee\":\"secretary@ebarangay.local\",\"document_name\":\"Barangay Clearance\",\"method_label\":\"Cash\",\"amount_label\":\"₱50\",\"paid_at\":\"2026-11-05 14:35:27\",\"status_label\":\"Received\"}]', '2026-12-04 05:04:59');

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
(24, 36, 'BSG-00036', 'Chumchum Samaniego', 'Chumchum', NULL, 'Samaniego', NULL, '123', 'Hahaha street', '2005-12-21', 'female', 'single', '2026-11-23 14:37:09', '2026-11-23 06:36:03', '2026-11-23 06:37:09'),
(25, 39, 'BSG-00039', 'Cly Margarette', 'Cly', NULL, 'Margarette', NULL, 'HH-0058', 'purok 1', '2000-10-14', 'female', 'single', '2026-11-26 22:57:20', '2026-11-26 14:55:59', '2026-11-26 15:07:18'),
(1001, 1001, 'BSG-S001', 'Juan Cruz', 'Juan', NULL, 'Cruz', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '2025-01-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1002, 1002, 'BSG-S002', 'Maria Santos', 'Maria', NULL, 'Santos', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '2024-02-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1003, 1003, 'BSG-S003', 'Jose Reyes', 'Jose', NULL, 'Reyes', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '2023-03-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1004, 1004, 'BSG-S004', 'Ana Garcia', 'Ana', NULL, 'Garcia', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '2022-04-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1005, 1005, 'BSG-S005', 'Pedro Martinez', 'Pedro', NULL, 'Martinez', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '2021-05-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1006, 1006, 'BSG-S006', 'Luz Lopez', 'Luz', NULL, 'Lopez', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '2020-06-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1007, 1007, 'BSG-S007', 'Carlos Hernandez', 'Carlos', NULL, 'Hernandez', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '2019-07-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1008, 1008, 'BSG-S008', 'Rosa Perez', 'Rosa', NULL, 'Perez', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '2018-08-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1009, 1009, 'BSG-S009', 'Miguel Ramos', 'Miguel', NULL, 'Ramos', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '2017-09-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1010, 1010, 'BSG-S010', 'Teresa Torres', 'Teresa', NULL, 'Torres', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '2016-10-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1011, 1011, 'BSG-S011', 'Antonio Dela Cruz', 'Antonio', NULL, 'Dela Cruz', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '2015-11-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1012, 1012, 'BSG-S012', 'Cristina Mendoza', 'Cristina', NULL, 'Mendoza', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '2014-12-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1013, 1013, 'BSG-S013', 'Andres Flores', 'Andres', NULL, 'Flores', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '2013-01-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1014, 1014, 'BSG-S014', 'Corazon Navarro', 'Corazon', NULL, 'Navarro', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '2012-02-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1015, 1015, 'BSG-S015', 'Ricardo Rivera', 'Ricardo', NULL, 'Rivera', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '2011-03-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1016, 1016, 'BSG-S016', 'Marisol Gomez', 'Marisol', NULL, 'Gomez', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '2010-04-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1017, 1017, 'BSG-S017', 'Daniel Bautista', 'Daniel', NULL, 'Bautista', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '2025-05-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1018, 1018, 'BSG-S018', 'Erlinda Vargas', 'Erlinda', NULL, 'Vargas', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '2024-06-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1019, 1019, 'BSG-S019', 'Roberto Castillo', 'Roberto', NULL, 'Castillo', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '2023-07-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1020, 1020, 'BSG-S020', 'Imelda Alvarez', 'Imelda', NULL, 'Alvarez', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '2022-08-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1021, 1021, 'BSG-S021', 'Juan Cruz', 'Juan', NULL, 'Cruz', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '2021-09-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1022, 1022, 'BSG-S022', 'Maria Santos', 'Maria', NULL, 'Santos', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '2020-10-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1023, 1023, 'BSG-S023', 'Jose Reyes', 'Jose', NULL, 'Reyes', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '2007-11-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1024, 1024, 'BSG-S024', 'Ana Garcia', 'Ana', NULL, 'Garcia', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '2006-12-01', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1025, 1025, 'BSG-S025', 'Pedro Martinez', 'Pedro', NULL, 'Martinez', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '2005-01-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1026, 1026, 'BSG-S026', 'Luz Lopez', 'Luz', NULL, 'Lopez', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '2004-02-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1027, 1027, 'BSG-S027', 'Carlos Hernandez', 'Carlos', NULL, 'Hernandez', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '2003-03-22', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1028, 1028, 'BSG-S028', 'Rosa Perez', 'Rosa', NULL, 'Perez', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '2002-04-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1029, 1029, 'BSG-S029', 'Miguel Ramos', 'Miguel', NULL, 'Ramos', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '2001-05-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1030, 1030, 'BSG-S030', 'Teresa Torres', 'Teresa', NULL, 'Torres', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '2000-06-15', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1031, 1031, 'BSG-S031', 'Antonio Dela Cruz', 'Antonio', NULL, 'Dela Cruz', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '1999-07-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1032, 1032, 'BSG-S032', 'Cristina Mendoza', 'Cristina', NULL, 'Mendoza', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '1998-08-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1033, 1033, 'BSG-S033', 'Andres Flores', 'Andres', NULL, 'Flores', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '1997-09-08', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1034, 1034, 'BSG-S034', 'Corazon Navarro', 'Corazon', NULL, 'Navarro', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '1996-10-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1035, 1035, 'BSG-S035', 'Ricardo Rivera', 'Ricardo', NULL, 'Rivera', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '1995-11-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1036, 1036, 'BSG-S036', 'Marisol Gomez', 'Marisol', NULL, 'Gomez', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '1994-12-01', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1037, 1037, 'BSG-S037', 'Daniel Bautista', 'Daniel', NULL, 'Bautista', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '1993-01-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1038, 1038, 'BSG-S038', 'Erlinda Vargas', 'Erlinda', NULL, 'Vargas', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '1992-02-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1039, 1039, 'BSG-S039', 'Roberto Castillo', 'Roberto', NULL, 'Castillo', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '2007-03-22', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1040, 1040, 'BSG-S040', 'Imelda Alvarez', 'Imelda', NULL, 'Alvarez', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '2006-04-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1041, 1041, 'BSG-S041', 'Juan Cruz', 'Juan', NULL, 'Cruz', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '2005-05-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1042, 1042, 'BSG-S042', 'Maria Santos', 'Maria', NULL, 'Santos', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '2004-06-15', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1043, 1043, 'BSG-S043', 'Jose Reyes', 'Jose', NULL, 'Reyes', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '2003-07-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1044, 1044, 'BSG-S044', 'Ana Garcia', 'Ana', NULL, 'Garcia', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '2002-08-01', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1045, 1045, 'BSG-S045', 'Pedro Martinez', 'Pedro', NULL, 'Martinez', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '2001-09-08', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1046, 1046, 'BSG-S046', 'Luz Lopez', 'Luz', NULL, 'Lopez', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '2000-10-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1047, 1047, 'BSG-S047', 'Carlos Hernandez', 'Carlos', NULL, 'Hernandez', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '1999-11-22', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1048, 1048, 'BSG-S048', 'Rosa Perez', 'Rosa', NULL, 'Perez', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '1998-12-01', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1049, 1049, 'BSG-S049', 'Miguel Ramos', 'Miguel', NULL, 'Ramos', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '1997-01-08', 'male', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1050, 1050, 'BSG-S050', 'Teresa Torres', 'Teresa', NULL, 'Torres', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '1996-02-15', 'female', 'single', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1051, 1051, 'BSG-S051', 'Antonio Dela Cruz', 'Antonio', NULL, 'Dela Cruz', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '1995-03-22', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1052, 1052, 'BSG-S052', 'Cristina Mendoza', 'Cristina', NULL, 'Mendoza', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '1990-04-01', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1053, 1053, 'BSG-S053', 'Andres Flores', 'Andres', NULL, 'Flores', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '1989-05-08', 'male', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1054, 1054, 'BSG-S054', 'Corazon Navarro', 'Corazon', NULL, 'Navarro', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '1988-06-15', 'female', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1055, 1055, 'BSG-S055', 'Ricardo Rivera', 'Ricardo', NULL, 'Rivera', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '1987-07-22', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1056, 1056, 'BSG-S056', 'Marisol Gomez', 'Marisol', NULL, 'Gomez', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '1986-08-01', 'female', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1057, 1057, 'BSG-S057', 'Daniel Bautista', 'Daniel', NULL, 'Bautista', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '1985-09-08', 'male', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1058, 1058, 'BSG-S058', 'Erlinda Vargas', 'Erlinda', NULL, 'Vargas', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '1984-10-15', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1059, 1059, 'BSG-S059', 'Roberto Castillo', 'Roberto', NULL, 'Castillo', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '1983-11-22', 'male', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1060, 1060, 'BSG-S060', 'Imelda Alvarez', 'Imelda', NULL, 'Alvarez', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '1982-12-01', 'female', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1061, 1061, 'BSG-S061', 'Juan Cruz', 'Juan', NULL, 'Cruz', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '1981-01-08', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1062, 1062, 'BSG-S062', 'Maria Santos', 'Maria', NULL, 'Santos', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '1980-02-15', 'female', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1063, 1063, 'BSG-S063', 'Jose Reyes', 'Jose', NULL, 'Reyes', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '1979-03-22', 'male', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1064, 1064, 'BSG-S064', 'Ana Garcia', 'Ana', NULL, 'Garcia', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '1978-04-01', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1065, 1065, 'BSG-S065', 'Pedro Martinez', 'Pedro', NULL, 'Martinez', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '1977-05-08', 'male', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1066, 1066, 'BSG-S066', 'Luz Lopez', 'Luz', NULL, 'Lopez', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '1976-06-15', 'female', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1067, 1067, 'BSG-S067', 'Carlos Hernandez', 'Carlos', NULL, 'Hernandez', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '1975-07-22', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1068, 1068, 'BSG-S068', 'Rosa Perez', 'Rosa', NULL, 'Perez', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '1974-08-01', 'female', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1069, 1069, 'BSG-S069', 'Miguel Ramos', 'Miguel', NULL, 'Ramos', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '1973-09-08', 'male', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1070, 1070, 'BSG-S070', 'Teresa Torres', 'Teresa', NULL, 'Torres', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '1972-10-15', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1071, 1071, 'BSG-S071', 'Antonio Dela Cruz', 'Antonio', NULL, 'Dela Cruz', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '1971-11-22', 'male', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1072, 1072, 'BSG-S072', 'Cristina Mendoza', 'Cristina', NULL, 'Mendoza', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '1970-12-01', 'female', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1073, 1073, 'BSG-S073', 'Andres Flores', 'Andres', NULL, 'Flores', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '1969-01-08', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1074, 1074, 'BSG-S074', 'Corazon Navarro', 'Corazon', NULL, 'Navarro', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '1968-02-15', 'female', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1075, 1075, 'BSG-S075', 'Ricardo Rivera', 'Ricardo', NULL, 'Rivera', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '1967-03-22', 'male', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1076, 1076, 'BSG-S076', 'Marisol Gomez', 'Marisol', NULL, 'Gomez', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '1990-04-01', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1077, 1077, 'BSG-S077', 'Daniel Bautista', 'Daniel', NULL, 'Bautista', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '1989-05-08', 'male', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1078, 1078, 'BSG-S078', 'Erlinda Vargas', 'Erlinda', NULL, 'Vargas', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '1988-06-15', 'female', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1079, 1079, 'BSG-S079', 'Roberto Castillo', 'Roberto', NULL, 'Castillo', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '1987-07-22', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1080, 1080, 'BSG-S080', 'Imelda Alvarez', 'Imelda', NULL, 'Alvarez', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '1986-08-01', 'female', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1081, 1081, 'BSG-S081', 'Juan Cruz', 'Juan', NULL, 'Cruz', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '1985-09-08', 'male', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00');
INSERT INTO `residents` (`id`, `user_id`, `resident_code`, `full_name`, `first_name`, `middle_name`, `last_name`, `suffix`, `household_number`, `address_line`, `birth_date`, `sex`, `civil_status`, `profile_completed_at`, `created_at`, `updated_at`) VALUES
(1082, 1082, 'BSG-S082', 'Maria Santos', 'Maria', NULL, 'Santos', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '1984-10-15', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1083, 1083, 'BSG-S083', 'Jose Reyes', 'Jose', NULL, 'Reyes', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '1983-11-22', 'male', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1084, 1084, 'BSG-S084', 'Ana Garcia', 'Ana', NULL, 'Garcia', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '1982-12-01', 'female', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1085, 1085, 'BSG-S085', 'Pedro Martinez', 'Pedro', NULL, 'Martinez', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '1964-01-08', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1086, 1086, 'BSG-S086', 'Luz Lopez', 'Luz', NULL, 'Lopez', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '1963-02-15', 'female', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1087, 1087, 'BSG-S087', 'Carlos Hernandez', 'Carlos', NULL, 'Hernandez', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '1962-03-22', 'male', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1088, 1088, 'BSG-S088', 'Rosa Perez', 'Rosa', NULL, 'Perez', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '1961-04-01', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1089, 1089, 'BSG-S089', 'Miguel Ramos', 'Miguel', NULL, 'Ramos', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '1960-05-08', 'male', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1090, 1090, 'BSG-S090', 'Teresa Torres', 'Teresa', NULL, 'Torres', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '1959-06-15', 'female', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1091, 1091, 'BSG-S091', 'Antonio Dela Cruz', 'Antonio', NULL, 'Dela Cruz', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '1958-07-22', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1092, 1092, 'BSG-S092', 'Cristina Mendoza', 'Cristina', NULL, 'Mendoza', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '1957-08-01', 'female', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1093, 1093, 'BSG-S093', 'Andres Flores', 'Andres', NULL, 'Flores', NULL, NULL, 'Purok 5, Bucana, Nasugbu', '1956-09-08', 'male', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1094, 1094, 'BSG-S094', 'Corazon Navarro', 'Corazon', NULL, 'Navarro', NULL, NULL, 'Purok 6, Bucana, Nasugbu', '1955-10-15', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1095, 1095, 'BSG-S095', 'Ricardo Rivera', 'Ricardo', NULL, 'Rivera', NULL, NULL, 'Purok 7, Bucana, Nasugbu', '1954-11-22', 'male', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1096, 1096, 'BSG-S096', 'Marisol Gomez', 'Marisol', NULL, 'Gomez', NULL, NULL, 'Purok 8, Bucana, Nasugbu', '1953-12-01', 'female', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1097, 1097, 'BSG-S097', 'Daniel Bautista', 'Daniel', NULL, 'Bautista', NULL, NULL, 'Purok 1, Bucana, Nasugbu', '1952-01-08', 'male', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1098, 1098, 'BSG-S098', 'Erlinda Vargas', 'Erlinda', NULL, 'Vargas', NULL, NULL, 'Purok 2, Bucana, Nasugbu', '1951-02-15', 'female', 'widowed', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1099, 1099, 'BSG-S099', 'Roberto Castillo', 'Roberto', NULL, 'Castillo', NULL, NULL, 'Purok 3, Bucana, Nasugbu', '1950-03-22', 'male', 'separated', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1100, 1100, 'BSG-S100', 'Imelda Alvarez', 'Imelda', NULL, 'Alvarez', NULL, NULL, 'Purok 4, Bucana, Nasugbu', '1949-04-01', 'female', 'married', '2026-11-27 00:00:00', '2026-11-27 08:00:00', '2026-11-27 08:00:00'),
(1101, 1102, 'BSG-01102', 'Rosario Mark', 'Rosario', NULL, 'Mark', NULL, 'HH-123', '144 Fe Street, Barangay 6, Balayan', NULL, NULL, NULL, NULL, '2026-11-26 18:24:45', '2026-11-26 18:24:45'),
(1102, 1103, 'BSG-01103', 'Denise Bulic', 'Denise', NULL, 'Bulic', NULL, 'AB-1213', 'Miralles Subd, Wawa', '2005-10-13', 'female', 'single', '2026-11-27 12:44:23', '2026-11-27 04:42:58', '2026-11-27 04:44:23'),
(1103, 1104, 'BSG-01104', 'Faith Fully', 'Faith', NULL, 'Fully', NULL, 'HH-2345', 'Purok 3', NULL, NULL, NULL, NULL, '2026-11-27 05:39:24', '2026-11-27 05:39:24'),
(1104, 1105, 'BSG-01105', 'Lawrence Rosario', 'Lawrence', NULL, 'Rosario', NULL, 'HH-123', '144 Fe Street, Barangay 6, Balayan', '2012-04-18', 'male', 'single', '2026-12-01 16:03:16', '2026-12-01 08:02:45', '2026-12-01 08:03:16'),
(1105, 1106, 'BSG-01106', 'james inumerable balboa', 'james', 'inumerable', 'balboa', NULL, '12', 'Purok 4 Household #4-118', '2005-09-12', 'male', 'single', '2026-12-04 13:31:04', '2026-12-04 05:30:06', '2026-12-04 05:31:04'),
(1106, 1107, 'BSG-01107', 'cly margarette bendicio', 'cly', 'margarette', 'bendicio', NULL, NULL, 'purok 4', '2026-12-06', 'female', 'single', '2026-12-06 14:15:07', '2026-12-06 06:15:07', '2026-12-06 06:15:07');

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
(3, 2, 'secretary@ebarangay.local', 'Secretary', '09191234567', 'user-3-f02ea358a0c315f2.webp', '$2y$12$kyIQlIS8Ep3G8g3mBqm2JOw0Ij7ZcIH.vjoLwM0tHb0cgTKTIPrGa', 'official', 'active', '2026-10-31 17:03:08', '2026-10-31 17:03:08', '2026-12-07 18:25:45', '2026-11-16 13:06:00', 0, NULL, '2026-10-31 09:03:08', '2026-12-07 10:25:45', NULL),
(6, 3, 'admin@ebarangay.local', 'Chairman', '09201234567', NULL, '$2y$10$EPL/s2TC2FxIv3M6qVvYPOUZQSHYva4mN6P7S/lHmRig8iAgCs3gW', 'official', 'active', '2026-11-03 00:39:45', '2026-11-03 00:39:45', '2026-12-09 07:17:08', '2026-11-11 20:19:30', 0, NULL, '2026-11-02 16:39:45', '2026-12-08 23:17:08', NULL),
(8, 1, 'lawrencerosario237@gmail.com', 'Lawrence Rosario', '09918621341', 'user-8-c0afa25065f084ae.png', '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-04 13:11:24', NULL, '2026-12-09 01:50:26', '2026-11-04 13:11:24', 0, NULL, '2026-11-04 05:11:24', '2026-12-08 17:50:26', NULL),
(26, 1, 'margaaldea1406@gmail.com', 'Marga Aldea', '09481361596', 'user-26-daa8950de770c301.jpg', '$2y$12$T6Oiqn408QunhRzmB4gsAuX5uCoCHkcZlGkGAQcP6Z3CsEM83M7Fu', 'resident', 'deactivated', '2026-11-23 11:51:21', NULL, '2026-11-23 12:56:40', '2026-11-23 11:51:21', 0, NULL, '2026-11-23 03:51:21', '2026-11-23 06:07:34', '2026-11-23 14:07:34'),
(27, 1, 'klowymargarette@gmail.com', NULL, '09057341079', NULL, '$2y$12$XSyFfbUIJqo0G5ZyJUtlu.evUspGvzilMMXWOsyZjXkdms4X5o83y', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 04:04:57', '2026-11-23 04:04:57', NULL),
(28, 1, 'lheonardkeith@gmail.com', NULL, '09645577668', NULL, '$2y$12$InHtju/68k7uoAo5PXFzB.PoSJMsIZUJwcPoUHX9VqkMdEeSyBcMG', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 04:10:56', '2026-11-23 04:10:56', NULL),
(29, 1, 'ysabelleavena@gmail.com', NULL, '09123456786', NULL, '$2y$12$lRvfttX7gjxkzUEQ0q6T4OnH9AQ9VMo4vp9wQ69N31QhAuXT6en8.', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 04:12:06', '2026-11-23 04:12:06', NULL),
(30, 1, 'kharlyvan@gmail.com', NULL, '09057341076', NULL, '$2y$12$.avg.OaKFhKeSPVjrtLx.Ow/WcXshAfplRRuwXpSg76oP9wcOnC56', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 04:14:29', '2026-11-23 04:14:29', NULL),
(31, 2, 'mariesantos123@gmail.com', 'Marie Santos', '09777666547', NULL, '$2y$12$x3hD9JsP3RG54mMhJGK0a.iyqKjfKds7/LvID8H7vj1MXEBCN.bO.', 'official', 'active', '2026-11-23 12:20:35', NULL, '2026-11-23 14:22:03', '2026-11-23 12:20:35', 0, NULL, '2026-11-23 04:20:35', '2026-11-23 06:22:03', NULL),
(32, 2, 'angelojamesbalboa127@gmail.com', 'Mark Devilla', '09757266322', NULL, '$2y$12$DHAgiXukLxX.s7gPLzJelOlY5b9vznY4OPOyqnTJUa3gmITJ9QLLK', 'official', 'active', '2026-11-23 12:27:30', NULL, '2026-12-04 13:08:13', '2026-12-04 13:06:56', 0, NULL, '2026-11-23 04:27:30', '2026-12-04 05:08:13', NULL),
(33, 1, 'lawrenzzzzzzzz@gmail.com', NULL, '09222222222', NULL, '$2y$12$z42Gijbb78lEug8lbW1Yt.TXpoNMMUDWHUQ.T4SRbF12G1mCo0zeS', 'resident', 'deactivated', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 05:49:13', '2026-11-23 05:50:35', '2026-11-23 13:50:35'),
(34, 1, 'rosario@gmail.com', NULL, '09333333333', NULL, '$2y$12$LrjlFM99s9cvjkfDKBZFyOaWJfXV6ETpKO3rGCFFaVt6csAOOQPRS', 'resident', 'deactivated', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 05:58:51', '2026-11-23 05:58:57', '2026-11-23 13:58:57'),
(35, 1, 'lawrenzzzzzzz@gmail.com', NULL, '09333333332', NULL, '$2y$12$LqINnj9jVAJboRtt.Pni4uXQwsg763y2ROzeZ7aEXC8u8jBHO.FDm', 'resident', 'deactivated', NULL, NULL, NULL, NULL, 0, NULL, '2026-11-23 06:04:17', '2026-11-23 06:04:36', '2026-11-23 14:04:36'),
(36, 1, 'samaniegofaith6@gmail.com', NULL, '09777666545', NULL, '$2y$12$Z/DVqEQzL9JdAggQ7Yym2ulGdRx11ovkIIWXXyBoyI2OFa3YFORtS', 'resident', 'active', '2026-11-23 14:36:03', NULL, '2026-12-06 11:24:26', '2026-11-23 14:36:03', 0, NULL, '2026-11-23 06:36:03', '2026-12-06 03:24:26', NULL),
(37, 2, 'official@ebarangay.local', 'Lawrenz', '09123333333', NULL, '$2y$12$EYMRTqKn6m1bbJwlYXKxr.ojh4ce6NnmzWxYuUz7PjID6MHSDTL.S', 'official', 'active', '2026-11-23 22:37:48', NULL, '2026-11-23 22:39:29', '2026-11-23 22:37:48', 7, '2026-12-09 01:25:47', '2026-11-23 14:37:48', '2026-12-08 17:06:44', NULL),
(38, 2, 'treasurer@ebarangay.local', 'Lawrence Rosario', '09123444444', NULL, '$2y$12$WRtQuWDBT6LRKTU5/.LKZuMvFyUFaDTNYNcCNzsQ87z.NzoggAsZu', 'official', 'active', '2026-11-26 18:22:28', NULL, '2026-11-27 00:24:59', '2026-11-26 18:22:28', 0, NULL, '2026-11-26 10:22:28', '2026-11-26 16:24:59', NULL),
(39, 1, 'clymargarette@gmail.com', 'Cly Margarette', '09270776231', 'user-39-2aed8a9cf6519acc.jpg', '$2y$12$qPImWFL/HRw1ZNt0XVXp9ef3HQt3pm..mGatDQ96MC38s7iuP5Hzq', 'resident', 'active', '2026-11-26 22:55:59', NULL, '2026-12-06 07:56:19', '2026-12-06 07:55:51', 0, NULL, '2026-11-26 14:55:59', '2026-12-06 00:10:34', NULL),
(1001, 1, 'sample.resident001@ebarangay.local', 'Juan Cruz', '09100100001', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1002, 1, 'sample.resident002@ebarangay.local', 'Maria Santos', '09100100002', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1003, 1, 'sample.resident003@ebarangay.local', 'Jose Reyes', '09100100003', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1004, 1, 'sample.resident004@ebarangay.local', 'Ana Garcia', '09100100004', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1005, 1, 'sample.resident005@ebarangay.local', 'Pedro Martinez', '09100100005', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1006, 1, 'sample.resident006@ebarangay.local', 'Luz Lopez', '09100100006', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1007, 1, 'sample.resident007@ebarangay.local', 'Carlos Hernandez', '09100100007', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1008, 1, 'sample.resident008@ebarangay.local', 'Rosa Perez', '09100100008', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1009, 1, 'sample.resident009@ebarangay.local', 'Miguel Ramos', '09100100009', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1010, 1, 'sample.resident010@ebarangay.local', 'Teresa Torres', '09100100010', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1011, 1, 'sample.resident011@ebarangay.local', 'Antonio Dela Cruz', '09100100011', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1012, 1, 'sample.resident012@ebarangay.local', 'Cristina Mendoza', '09100100012', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1013, 1, 'sample.resident013@ebarangay.local', 'Andres Flores', '09100100013', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1014, 1, 'sample.resident014@ebarangay.local', 'Corazon Navarro', '09100100014', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1015, 1, 'sample.resident015@ebarangay.local', 'Ricardo Rivera', '09100100015', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1016, 1, 'sample.resident016@ebarangay.local', 'Marisol Gomez', '09100100016', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1017, 1, 'sample.resident017@ebarangay.local', 'Daniel Bautista', '09100100017', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1018, 1, 'sample.resident018@ebarangay.local', 'Erlinda Vargas', '09100100018', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1019, 1, 'sample.resident019@ebarangay.local', 'Roberto Castillo', '09100100019', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1020, 1, 'sample.resident020@ebarangay.local', 'Imelda Alvarez', '09100100020', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1021, 1, 'sample.resident021@ebarangay.local', 'Juan Cruz', '09100100021', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1022, 1, 'sample.resident022@ebarangay.local', 'Maria Santos', '09100100022', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1023, 1, 'sample.resident023@ebarangay.local', 'Jose Reyes', '09100100023', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1024, 1, 'sample.resident024@ebarangay.local', 'Ana Garcia', '09100100024', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1025, 1, 'sample.resident025@ebarangay.local', 'Pedro Martinez', '09100100025', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1026, 1, 'sample.resident026@ebarangay.local', 'Luz Lopez', '09100100026', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1027, 1, 'sample.resident027@ebarangay.local', 'Carlos Hernandez', '09100100027', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1028, 1, 'sample.resident028@ebarangay.local', 'Rosa Perez', '09100100028', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1029, 1, 'sample.resident029@ebarangay.local', 'Miguel Ramos', '09100100029', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1030, 1, 'sample.resident030@ebarangay.local', 'Teresa Torres', '09100100030', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1031, 1, 'sample.resident031@ebarangay.local', 'Antonio Dela Cruz', '09100100031', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1032, 1, 'sample.resident032@ebarangay.local', 'Cristina Mendoza', '09100100032', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1033, 1, 'sample.resident033@ebarangay.local', 'Andres Flores', '09100100033', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1034, 1, 'sample.resident034@ebarangay.local', 'Corazon Navarro', '09100100034', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1035, 1, 'sample.resident035@ebarangay.local', 'Ricardo Rivera', '09100100035', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1036, 1, 'sample.resident036@ebarangay.local', 'Marisol Gomez', '09100100036', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1037, 1, 'sample.resident037@ebarangay.local', 'Daniel Bautista', '09100100037', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1038, 1, 'sample.resident038@ebarangay.local', 'Erlinda Vargas', '09100100038', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1039, 1, 'sample.resident039@ebarangay.local', 'Roberto Castillo', '09100100039', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1040, 1, 'sample.resident040@ebarangay.local', 'Imelda Alvarez', '09100100040', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1041, 1, 'sample.resident041@ebarangay.local', 'Juan Cruz', '09100100041', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1042, 1, 'sample.resident042@ebarangay.local', 'Maria Santos', '09100100042', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1043, 1, 'sample.resident043@ebarangay.local', 'Jose Reyes', '09100100043', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1044, 1, 'sample.resident044@ebarangay.local', 'Ana Garcia', '09100100044', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1045, 1, 'sample.resident045@ebarangay.local', 'Pedro Martinez', '09100100045', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1046, 1, 'sample.resident046@ebarangay.local', 'Luz Lopez', '09100100046', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1047, 1, 'sample.resident047@ebarangay.local', 'Carlos Hernandez', '09100100047', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1048, 1, 'sample.resident048@ebarangay.local', 'Rosa Perez', '09100100048', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1049, 1, 'sample.resident049@ebarangay.local', 'Miguel Ramos', '09100100049', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1050, 1, 'sample.resident050@ebarangay.local', 'Teresa Torres', '09100100050', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1051, 1, 'sample.resident051@ebarangay.local', 'Antonio Dela Cruz', '09100100051', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1052, 1, 'sample.resident052@ebarangay.local', 'Cristina Mendoza', '09100100052', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1053, 1, 'sample.resident053@ebarangay.local', 'Andres Flores', '09100100053', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1054, 1, 'sample.resident054@ebarangay.local', 'Corazon Navarro', '09100100054', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL);
INSERT INTO `users` (`id`, `role_id`, `email`, `full_name`, `phone`, `avatar_filename`, `password_hash`, `account_type`, `status`, `email_verified_at`, `phone_verified_at`, `last_login_at`, `password_changed_at`, `failed_login_attempts`, `locked_until`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1055, 1, 'sample.resident055@ebarangay.local', 'Ricardo Rivera', '09100100055', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1056, 1, 'sample.resident056@ebarangay.local', 'Marisol Gomez', '09100100056', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1057, 1, 'sample.resident057@ebarangay.local', 'Daniel Bautista', '09100100057', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1058, 1, 'sample.resident058@ebarangay.local', 'Erlinda Vargas', '09100100058', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1059, 1, 'sample.resident059@ebarangay.local', 'Roberto Castillo', '09100100059', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1060, 1, 'sample.resident060@ebarangay.local', 'Imelda Alvarez', '09100100060', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1061, 1, 'sample.resident061@ebarangay.local', 'Juan Cruz', '09100100061', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1062, 1, 'sample.resident062@ebarangay.local', 'Maria Santos', '09100100062', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1063, 1, 'sample.resident063@ebarangay.local', 'Jose Reyes', '09100100063', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1064, 1, 'sample.resident064@ebarangay.local', 'Ana Garcia', '09100100064', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1065, 1, 'sample.resident065@ebarangay.local', 'Pedro Martinez', '09100100065', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1066, 1, 'sample.resident066@ebarangay.local', 'Luz Lopez', '09100100066', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1067, 1, 'sample.resident067@ebarangay.local', 'Carlos Hernandez', '09100100067', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1068, 1, 'sample.resident068@ebarangay.local', 'Rosa Perez', '09100100068', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1069, 1, 'sample.resident069@ebarangay.local', 'Miguel Ramos', '09100100069', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1070, 1, 'sample.resident070@ebarangay.local', 'Teresa Torres', '09100100070', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1071, 1, 'sample.resident071@ebarangay.local', 'Antonio Dela Cruz', '09100100071', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1072, 1, 'sample.resident072@ebarangay.local', 'Cristina Mendoza', '09100100072', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1073, 1, 'sample.resident073@ebarangay.local', 'Andres Flores', '09100100073', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1074, 1, 'sample.resident074@ebarangay.local', 'Corazon Navarro', '09100100074', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1075, 1, 'sample.resident075@ebarangay.local', 'Ricardo Rivera', '09100100075', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1076, 1, 'sample.resident076@ebarangay.local', 'Marisol Gomez', '09100100076', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1077, 1, 'sample.resident077@ebarangay.local', 'Daniel Bautista', '09100100077', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1078, 1, 'sample.resident078@ebarangay.local', 'Erlinda Vargas', '09100100078', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1079, 1, 'sample.resident079@ebarangay.local', 'Roberto Castillo', '09100100079', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1080, 1, 'sample.resident080@ebarangay.local', 'Imelda Alvarez', '09100100080', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1081, 1, 'sample.resident081@ebarangay.local', 'Juan Cruz', '09100100081', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1082, 1, 'sample.resident082@ebarangay.local', 'Maria Santos', '09100100082', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1083, 1, 'sample.resident083@ebarangay.local', 'Jose Reyes', '09100100083', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1084, 1, 'sample.resident084@ebarangay.local', 'Ana Garcia', '09100100084', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1085, 1, 'sample.resident085@ebarangay.local', 'Pedro Martinez', '09100100085', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1086, 1, 'sample.resident086@ebarangay.local', 'Luz Lopez', '09100100086', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1087, 1, 'sample.resident087@ebarangay.local', 'Carlos Hernandez', '09100100087', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1088, 1, 'sample.resident088@ebarangay.local', 'Rosa Perez', '09100100088', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1089, 1, 'sample.resident089@ebarangay.local', 'Miguel Ramos', '09100100089', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1090, 1, 'sample.resident090@ebarangay.local', 'Teresa Torres', '09100100090', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1091, 1, 'sample.resident091@ebarangay.local', 'Antonio Dela Cruz', '09100100091', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1092, 1, 'sample.resident092@ebarangay.local', 'Cristina Mendoza', '09100100092', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1093, 1, 'sample.resident093@ebarangay.local', 'Andres Flores', '09100100093', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1094, 1, 'sample.resident094@ebarangay.local', 'Corazon Navarro', '09100100094', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1095, 1, 'sample.resident095@ebarangay.local', 'Ricardo Rivera', '09100100095', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1096, 1, 'sample.resident096@ebarangay.local', 'Marisol Gomez', '09100100096', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1097, 1, 'sample.resident097@ebarangay.local', 'Daniel Bautista', '09100100097', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1098, 1, 'sample.resident098@ebarangay.local', 'Erlinda Vargas', '09100100098', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1099, 1, 'sample.resident099@ebarangay.local', 'Roberto Castillo', '09100100099', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1100, 1, 'sample.resident100@ebarangay.local', 'Imelda Alvarez', '09100100100', NULL, '$2y$10$ekJBob8QrNVyOJOqRob/Neqz5.1MYoTIfQjeLGusxMtZLcwBbxBEe', 'resident', 'active', '2026-11-27 00:00:00', NULL, NULL, NULL, 0, NULL, '2026-11-27 08:00:00', '2026-11-27 08:00:00', NULL),
(1101, 2, 'sec@ebarangay.local', 'Lawrence Rosario', '09123444544', NULL, '$2y$12$0QvBm6hxs7/2iKXXYz6VkeNDfsiuSuwhjvJKmnizA5P27/nohQ4Dy', 'official', 'active', '2026-11-27 02:16:50', NULL, '2026-12-09 01:45:26', '2026-11-27 02:16:50', 0, NULL, '2026-11-26 18:16:50', '2026-12-08 17:45:26', NULL),
(1102, 1, 'rosariomark649@gmail.com', NULL, '09123375431', NULL, '$2y$12$/Cuy5UFpITC9GjJh8pdAa.zcyf/hzOBjKE39j0NSR0xZ.pbyTV5Vi', 'resident', 'active', '2026-11-27 02:24:45', NULL, NULL, '2026-11-27 02:24:45', 0, NULL, '2026-11-26 18:24:45', '2026-11-26 18:24:45', NULL),
(1103, 1, 'euann0913@gmail.com', NULL, '09170879865', NULL, '$2y$12$BtqsciBNCBKzq.iGrs4u8uZL4kC7jYsRTrjhIdOmfuS3vDfW8VqlO', 'resident', 'active', '2026-11-27 12:42:58', NULL, '2026-11-27 12:43:06', '2026-11-27 12:42:58', 0, NULL, '2026-11-27 04:42:58', '2026-11-27 04:43:06', NULL),
(1104, 1, 'arnoldsamaniego268@gmail.com', NULL, '09736464637', NULL, '$2y$12$jztDLG5YT9YaUmTgXc/2AOeL4W9BHnmuph8i.8IfQCcBklaZsVz.W', 'resident', 'active', '2026-11-27 13:39:24', NULL, '2026-11-27 13:40:02', '2026-11-27 13:39:24', 0, NULL, '2026-11-27 05:39:24', '2026-11-27 05:40:02', NULL),
(1105, 1, 'rosariolawrence0@gmail.com', NULL, '09812311111', NULL, '$2y$12$AhZVVhwf6q9d6xN7fYXX9OXuM7QvM0OiixyGaJHczz613RW7xQQNC', 'resident', 'active', '2026-12-01 16:02:45', NULL, '2026-12-06 13:14:27', '2026-12-01 16:02:45', 0, NULL, '2026-12-01 08:02:45', '2026-12-06 05:14:27', NULL),
(1106, 1, 'angelobalboa6@gmail.com', NULL, '09344559799', NULL, '$2y$12$GSYy33HMF9pYMSUjiERk2escqRyWGNtbuWcwAzdcj1Z5ItGhiKQO.', 'resident', 'active', '2026-12-04 13:30:06', NULL, '2026-12-07 18:24:41', '2026-12-04 13:30:06', 0, NULL, '2026-12-04 05:30:06', '2026-12-07 10:24:41', NULL),
(1107, 1, 'margarettealdea@gmail.com', NULL, '09123456778', NULL, '$2y$12$5OcMejO.Y2LKuKMd2bVJROXd0fRWqNsymJSq1GBiLigxZKTZZezNC', 'resident', 'active', NULL, NULL, NULL, NULL, 0, NULL, '2026-12-06 06:15:07', '2026-12-06 06:15:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_permissions`
--

CREATE TABLE `user_permissions` (
  `user_id` int(11) NOT NULL,
  `permission_code` varchar(64) NOT NULL,
  `granted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user_permissions`
--

INSERT INTO `user_permissions` (`user_id`, `permission_code`, `granted_by`, `created_at`) VALUES
(22, 'budget.manage', 6, '2026-11-26 10:20:38'),
(31, 'budget.manage', 6, '2026-11-26 10:20:38'),
(32, 'budget.manage', 6, '2026-11-26 10:20:38'),
(37, 'projects.manage', 6, '2026-11-23 14:37:48'),
(38, 'budget.manage', 6, '2026-11-26 10:22:28'),
(1101, 'projects.manage', 6, '2026-11-26 18:16:50');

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
-- Indexes for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_auth_tokens_hash` (`token_hash`),
  ADD KEY `idx_auth_tokens_user_type` (`user_id`,`type`),
  ADD KEY `idx_auth_tokens_expires` (`expires_at`),
  ADD KEY `idx_auth_tokens_type_used` (`type`,`used_at`),
  ADD KEY `idx_auth_tokens_destination_type` (`destination`,`type`);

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
  ADD KEY `idx_blotter_reports_reported` (`reported_user_id`,`status`),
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
-- Indexes for table `dashboard_year_sectors`
--
ALTER TABLE `dashboard_year_sectors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dashboard_year_sectors_year_sector` (`fiscal_year`,`sector`);

--
-- Indexes for table `dashboard_year_stats`
--
ALTER TABLE `dashboard_year_stats`
  ADD PRIMARY KEY (`fiscal_year`);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `attendance_records`
--
ALTER TABLE `attendance_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `blotter_reports`
--
ALTER TABLE `blotter_reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `dashboard_year_sectors`
--
ALTER TABLE `dashboard_year_sectors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `official_applications`
--
ALTER TABLE `official_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `residents`
--
ALTER TABLE `residents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1107;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1108;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
