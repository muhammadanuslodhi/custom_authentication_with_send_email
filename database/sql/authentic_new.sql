-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Oct 15, 2025 at 05:06 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `authentic_new`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('KG3rnbqTcDHHhz1tvh76kJrmHV5N6LyaMtzLL6K1', 15, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoicnBXQzRCNnd4MjVQOXZBUmJMdDNkV0d1ekN0NFU5T0xObzBwNHhoRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxNTt9', 1760543740);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Zaid', 'zaid1020@gmail.com', NULL, '$2y$12$wHvGfyVVKk4LI4Foij5XEe6qIcMkOYVQL0iDBEMj/Hq3MJfMLzuW6', NULL, '2025-10-08 08:19:08', '2025-10-08 08:19:08'),
(2, 'Anas', 'anus786@signinid.com', NULL, '$2y$12$dbFHXjC1Y2R/.ckroV.PJe6vFExHsoPQK.T6Hxkc28dtM9k/pbMhm', NULL, '2025-10-08 10:57:00', '2025-10-08 10:57:00'),
(3, 'Ayan', 'ayan@gmail.com', NULL, '$2y$12$I59H1GKqizdnuoI1zYEHDuFE.uzAmceUHtjy.HgUqAVaadkV78pbm', NULL, '2025-10-09 05:02:48', '2025-10-09 05:02:48'),
(4, 'Anas', 'anas123@gmail.com', NULL, '$2y$12$na/QVIYmc0chad4Lh9cm5O20CuCSKSHXESAvulV3IzMAfKaPMK5LC', NULL, '2025-10-13 02:58:49', '2025-10-13 02:58:49'),
(5, 'Ahmed', 'ahmed123@gmail.com', NULL, '$2y$12$h2Ly4ZbwklR2pIqRRbAuNeeOi4Ia4t4Wy4ooMSznv8Akyvg133yRm', NULL, '2025-10-13 06:13:10', '2025-10-13 06:13:10'),
(6, 'Ahmed', 'Ali@gmail.com', NULL, '$2y$12$fX5OG7AkFBWVspqi7w1Nbu2rJg.VJgy012RMpGqxQJhIkkKbn5iX2', NULL, '2025-10-13 09:01:56', '2025-10-13 09:01:56'),
(7, 'Anas', 'anasdev10@gmail.com', NULL, '$2y$12$IIlSsb0YAO6tzCkw.5vGheJDXp4V0cClItq7MDb8PjtUhJ1K0rCBS', NULL, '2025-10-15 06:23:54', '2025-10-15 06:23:54'),
(8, 'Ahmed', 'anasdev20@gmail.com', NULL, '$2y$12$ZNZXpd9E1cauDeBlCqHEnOlmtQmrWyrJpwrbwWInG1kb/Wxa8NaMq', NULL, '2025-10-15 06:30:12', '2025-10-15 06:30:12'),
(9, 'Ali', 'anasdev102@gmail.com', NULL, '$2y$12$udtINZkPXKgcj5qgvathoekV2wC5ogtF6LXwDslo0hMvAHPni9N7a', NULL, '2025-10-15 06:36:53', '2025-10-15 06:36:53'),
(10, 'Adil', 'anuslodhi6@gmail.com', NULL, '$2y$12$PTEFh5s5c4mOcGqVL20rSOx9bEDhEX5UsENvsjfaYvjy0aB2Pdl.a', NULL, '2025-10-15 06:44:24', '2025-10-15 06:44:24'),
(11, 'Adil', 'anuslodhi76@gmail.com', NULL, '$2y$12$fcEqzGEmOH/7laAMxqLYlOMQrU9yrkNKmzeYZMd7LfJo4jkue01AC', NULL, '2025-10-15 07:08:52', '2025-10-15 07:08:52'),
(12, 'Nasir', 'anuslodhi7@gmail.com', NULL, '$2y$12$9MYlAzQ5S/aZJCFIqGqH3Ob88SUFICC1AxSmd.DSgjqji63J4rjXG', NULL, '2025-10-15 10:45:54', '2025-10-15 10:45:54'),
(13, 'Nasir', 'anuslodhi78@gmail.com', NULL, '$2y$12$WYnvcnQtiLFVZwz.Fm.37OlFyJSI4h7LXawHLLZ4n.RQL98FfsK3K', NULL, '2025-10-15 10:49:44', '2025-10-15 10:49:44'),
(14, 'Nasir', 'anuslodhi786@gmail.com', NULL, '$2y$12$dswkZOPi3CvJORVSUQG4mOF8W/ihX3/L6dUZE6jts6JWlc4B3aNpW', NULL, '2025-10-15 10:53:51', '2025-10-15 10:53:51'),
(15, 'ayan', 'anasdev1020@gmail.com', NULL, '$2y$12$M9SKqzLbKMMVmblj0LekbOyiav15eA.pDDK/Q4mJTI9oyBDK5TFS6', NULL, '2025-10-15 10:55:37', '2025-10-15 10:55:37');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
