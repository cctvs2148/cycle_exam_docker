-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 25, 2026 at 11:43 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cycle_exam`
--

-- --------------------------------------------------------

--
-- Table structure for table `attempt_answers`
--

CREATE TABLE `attempt_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `selected_option` enum('A','B','C','D') DEFAULT NULL,
  `is_correct` tinyint(1) DEFAULT NULL,
  `marks_awarded` decimal(8,2) NOT NULL DEFAULT 0.00,
  `saved_at` datetime NOT NULL DEFAULT current_timestamp(),
  `is_flagged` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attempt_answers`
--

INSERT INTO `attempt_answers` (`id`, `attempt_id`, `question_id`, `selected_option`, `is_correct`, `marks_awarded`, `saved_at`, `is_flagged`) VALUES
(1, 1, 1, 'D', 1, 1.00, '2026-10-24 12:26:47', 0),
(16, 2, 2, 'A', 1, 1.00, '2026-10-24 13:07:33', 0),
(17, 2, 3, 'D', 0, 0.00, '2026-10-24 13:07:33', 0),
(19, 2, 4, 'B', 0, 0.00, '2026-10-24 13:07:33', 0),
(20, 2, 5, 'B', 1, 1.00, '2026-10-24 13:07:33', 1);

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `target_type` varchar(80) DEFAULT NULL,
  `target_id` varchar(100) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `actor_user_id`, `action`, `target_type`, `target_id`, `metadata`, `ip_address`, `created_at`) VALUES
(1, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-10-23 20:15:10'),
(2, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-23 20:15:41'),
(3, 1, 'password_changed', 'user', '1', '[]', '::1', '2026-10-23 20:16:13'),
(4, 1, 'subject_created', 'subject', '1', '[]', '::1', '2026-10-23 20:18:38'),
(5, 1, 'student_csv_import', 'students', NULL, '{\"inserted\":0,\"skipped\":0,\"errors\":3}', '::1', '2026-10-23 20:20:22'),
(6, 1, 'student_csv_import', 'students', NULL, '{\"inserted\":0,\"skipped\":0,\"errors\":3}', '::1', '2026-10-23 20:20:50'),
(7, 1, 'student_csv_import', 'students', NULL, '{\"inserted\":0,\"skipped\":0,\"errors\":2}', '::1', '2026-10-23 20:21:46'),
(8, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-23 20:23:21'),
(9, 1, 'student_created', 'user', '2', '[]', '::1', '2026-10-23 20:30:14'),
(10, 1, 'student_csv_import', 'students', NULL, '{\"inserted\":0,\"skipped\":0,\"errors\":2}', '::1', '2026-10-23 20:30:35'),
(11, 1, 'student_csv_import', 'students', NULL, '{\"inserted\":0,\"skipped\":0,\"errors\":2}', '::1', '2026-10-23 20:32:37'),
(12, 1, 'student_csv_import', 'students', NULL, '{\"inserted\":0,\"skipped\":0,\"errors\":2}', '::1', '2026-10-23 20:34:58'),
(13, 1, 'student_csv_import', 'students', NULL, '{\"inserted\":2,\"skipped\":0,\"errors\":0}', '::1', '2026-10-23 20:42:27'),
(14, 1, 'student_status_toggled', 'user', '3', '[]', '::1', '2026-10-23 20:42:33'),
(15, 1, 'student_status_toggled', 'user', '3', '[]', '::1', '2026-10-23 20:42:35'),
(16, 1, 'student_password_reset', 'user', '3', '[]', '::1', '2026-10-23 20:42:39'),
(17, 1, 'student_status_toggled', 'user', '3', '[]', '::1', '2026-10-23 20:43:03'),
(18, 1, 'student_status_toggled', 'user', '3', '[]', '::1', '2026-10-23 20:43:05'),
(19, 1, 'student_password_reset', 'user', '3', '[]', '::1', '2026-10-23 20:43:14'),
(20, 3, 'login_success', 'user', '3', '[]', '::1', '2026-10-23 20:43:57'),
(21, 3, 'password_changed', 'user', '3', '[]', '::1', '2026-10-23 20:44:15'),
(22, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 11:36:12'),
(23, 1, 'student_created', 'user', '5', '[]', '::1', '2026-10-24 11:38:55'),
(24, 1, 'student_password_reset', 'user', '5', '[]', '::1', '2026-10-24 11:39:11'),
(25, 1, 'question_created', 'question', '1', '[]', '::1', '2026-10-24 11:41:05'),
(26, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"ARUN\"}', '::1', '2026-10-24 11:41:23'),
(27, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"arun\"}', '::1', '2026-10-24 11:41:31'),
(28, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"arun\"}', '::1', '2026-10-24 11:41:45'),
(29, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 11:41:53'),
(30, 1, 'student_password_reset', 'user', '5', '[]', '::1', '2026-10-24 11:42:10'),
(31, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 11:42:35'),
(32, 5, 'password_changed', 'user', '5', '[]', '::1', '2026-10-24 11:42:40'),
(33, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 11:43:01'),
(34, 1, 'exam_created', 'exam', '1', '[]', '::1', '2026-10-24 11:45:05'),
(35, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 11:45:26'),
(36, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 11:46:01'),
(37, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 11:47:31'),
(38, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 11:48:00'),
(39, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 11:58:38'),
(40, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 11:59:49'),
(41, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:00:58'),
(42, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:13:38'),
(43, 1, 'exam_updated', 'exam', '1', '[]', '::1', '2026-10-24 12:14:24'),
(44, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 12:14:40'),
(45, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:21:11'),
(46, 1, 'exam_updated', 'exam', '1', '[]', '::1', '2026-10-24 12:23:19'),
(47, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 12:23:38'),
(48, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 12:26:37'),
(49, 5, 'exam_submitted', 'attempt', '1', '{\"automatic\":false}', '::1', '2026-10-24 12:26:47'),
(50, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:27:13'),
(51, 1, 'result_published', 'result', '1', '[]', '::1', '2026-10-24 12:27:51'),
(52, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 12:28:11'),
(53, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:35:47'),
(54, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 12:36:27'),
(55, 5, 'password_changed', 'user', '5', '[]', '::1', '2026-10-24 12:36:52'),
(56, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:37:15'),
(57, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:43:38'),
(58, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:50:05'),
(59, 1, 'subject_created', 'subject', '2', '[]', '::1', '2026-10-24 12:50:24'),
(60, 1, 'question_created', 'question', '2', '[]', '::1', '2026-10-24 12:51:17'),
(61, 1, 'question_created', 'question', '3', '[]', '::1', '2026-10-24 12:52:11'),
(62, 1, 'question_created', 'question', '4', '[]', '::1', '2026-10-24 12:53:00'),
(63, 1, 'question_created', 'question', '5', '[]', '::1', '2026-10-24 12:53:52'),
(64, 1, 'exam_created', 'exam', '2', '[]', '::1', '2026-10-24 12:55:04'),
(65, 1, 'exam_updated', 'exam', '2', '[]', '::1', '2026-10-24 12:55:23'),
(66, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 12:55:36'),
(67, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 12:59:01'),
(68, 1, 'subject_created', 'subject', '3', '[]', '::1', '2026-10-24 12:59:21'),
(69, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 13:00:27'),
(70, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:00:53'),
(71, 1, 'exam_updated', 'exam', '2', '[]', '::1', '2026-10-24 13:01:07'),
(72, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 13:01:20'),
(73, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-10-24 13:02:00'),
(74, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:02:11'),
(75, 1, 'exam_updated', 'exam', '2', '[]', '::1', '2026-10-24 13:02:41'),
(76, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:05:12'),
(77, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 13:05:37'),
(78, 5, 'exam_submitted', 'attempt', '2', '{\"automatic\":false}', '::1', '2026-10-24 13:07:33'),
(79, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:07:45'),
(80, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 13:08:19'),
(81, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:08:36'),
(82, 1, 'result_published', 'result', '2', '[]', '::1', '2026-10-24 13:08:40'),
(83, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 13:09:00'),
(84, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:17:45'),
(85, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:27:12'),
(86, 1, 'staff_created', 'user', '6', '{\"role\":\"teacher\"}', '::1', '2026-10-24 13:33:20'),
(87, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"20240\"}', '::1', '2026-10-24 13:33:38'),
(88, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:33:46'),
(89, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"mari\"}', '::1', '2026-10-24 13:35:17'),
(90, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:35:30'),
(91, 1, 'staff_password_reset', 'user', '6', '{\"role\":\"teacher\"}', '::1', '2026-10-24 13:42:20'),
(92, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"mari\"}', '::1', '2026-10-24 13:42:35'),
(93, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:42:52'),
(94, 1, 'staff_status_toggled', 'user', '6', '{\"role\":\"teacher\"}', '::1', '2026-10-24 13:42:56'),
(95, 1, 'staff_status_toggled', 'user', '6', '{\"role\":\"teacher\"}', '::1', '2026-10-24 13:42:59'),
(96, 6, 'login_success', 'user', '6', '[]', '::1', '2026-10-24 13:43:35'),
(97, 6, 'password_changed', 'user', '6', '[]', '::1', '2026-10-24 13:43:41'),
(98, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 13:44:33'),
(99, 1, 'staff_created', 'user', '7', '{\"role\":\"exam_admin\"}', '::1', '2026-10-24 13:45:26'),
(100, 1, 'staff_password_reset', 'user', '7', '{\"role\":\"exam_admin\"}', '::1', '2026-10-24 13:45:30'),
(101, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"srini\"}', '::1', '2026-10-24 13:46:05'),
(102, 7, 'login_success', 'user', '7', '[]', '::1', '2026-10-24 13:46:10'),
(103, 7, 'password_changed', 'user', '7', '[]', '::1', '2026-10-24 13:46:13'),
(104, 7, 'subject_updated', 'subject', '2', '[]', '::1', '2026-10-24 13:46:57'),
(105, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 15:35:57'),
(106, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 15:37:06'),
(107, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"srini\"}', '::1', '2026-10-24 15:38:26'),
(108, 7, 'login_success', 'user', '7', '[]', '::1', '2026-10-24 15:38:31'),
(109, 7, 'exam_created', 'exam', '3', '{\"exam_pattern\":\"typing\"}', '::1', '2026-10-24 15:44:49'),
(110, 7, 'descriptive_question_created', 'descriptive_question', '1', '[]', '::1', '2026-10-24 15:51:55'),
(111, 7, 'exam_updated', 'exam', '3', '{\"exam_pattern\":\"typing\"}', '::1', '2026-10-24 15:53:43'),
(112, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 15:54:00'),
(113, 5, 'exam_submitted', 'attempt', '3', '{\"automatic\":false,\"pending_review\":false}', '::1', '2026-10-24 15:55:21'),
(114, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 15:55:46'),
(115, 1, 'exam_status_updated', 'exam', '3', '{\"status\":\"closed\"}', '::1', '2026-10-24 15:58:22'),
(116, 1, 'exam_status_updated', 'exam', '2', '{\"status\":\"closed\"}', '::1', '2026-10-24 15:58:28'),
(117, 1, 'exam_status_updated', 'exam', '1', '{\"status\":\"closed\"}', '::1', '2026-10-24 15:58:32'),
(118, 1, 'descriptive_answer_reviewed', 'descriptive_answer', '1', '{\"awarded_marks\":2,\"reason\":\"ok\"}', '::1', '2026-10-24 16:00:16'),
(119, 1, 'descriptive_answer_reviewed', 'descriptive_answer', '1', '{\"awarded_marks\":2,\"reason\":\"ok\"}', '::1', '2026-10-24 16:00:33'),
(120, 1, 'exam_created', 'exam', '4', '{\"exam_pattern\":\"mixed\"}', '::1', '2026-10-24 16:03:05'),
(121, 1, 'descriptive_question_created', 'descriptive_question', '2', '[]', '::1', '2026-10-24 16:03:41'),
(122, 1, 'descriptive_question_created', 'descriptive_question', '3', '[]', '::1', '2026-10-24 16:04:32'),
(123, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 16:05:43'),
(124, 1, 'descriptive_question_updated', 'descriptive_question', '3', '[]', '::1', '2026-10-24 16:06:04'),
(125, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 16:06:23'),
(126, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 16:06:46'),
(127, 1, 'exam_updated', 'exam', '4', '{\"exam_pattern\":\"mixed\"}', '::1', '2026-10-24 16:07:00'),
(128, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 16:07:18'),
(129, 5, 'exam_submitted', 'attempt', '4', '{\"automatic\":false,\"pending_review\":true}', '::1', '2026-10-24 16:08:48'),
(130, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-24 16:09:06'),
(131, 1, 'descriptive_answer_reviewed', 'descriptive_answer', '16', '{\"awarded_marks\":2,\"reason\":\"ok\"}', '::1', '2026-10-24 16:10:48'),
(132, 1, 'descriptive_answer_reviewed', 'descriptive_answer', '26', '{\"awarded_marks\":5,\"reason\":\"ok\"}', '::1', '2026-10-24 16:11:23'),
(133, 1, 'result_published', 'result', '6', '[]', '::1', '2026-10-24 16:12:24'),
(134, 1, 'result_published', 'result', '3', '[]', '::1', '2026-10-24 16:12:26'),
(135, 5, 'login_success', 'user', '5', '[]', '::1', '2026-10-24 16:12:39'),
(136, 7, 'login_success', 'user', '7', '[]', '::1', '2026-10-24 16:18:37'),
(137, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-27 13:32:07'),
(138, 1, 'descriptive_answer_reviewed', 'descriptive_answer', '26', '{\"awarded_marks\":5,\"reason\":\"okk\"}', '::1', '2026-10-27 13:51:49'),
(139, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-27 13:52:21'),
(140, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-27 16:24:24'),
(141, 1, 'descriptive_question_archived', 'descriptive_question', '2', '[]', '::1', '2026-10-27 17:14:09'),
(142, 1, 'descriptive_question_archived', 'descriptive_question', '3', '[]', '::1', '2026-10-27 17:14:19'),
(143, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-27 19:36:54'),
(144, 1, 'subject_created', 'subject', '4', '[]', '::1', '2026-10-27 19:38:10'),
(145, 1, 'exam_created', 'exam', '5', '{\"exam_pattern\":\"typing\"}', '::1', '2026-10-27 19:47:21'),
(146, 1, 'descriptive_question_created', 'descriptive_question', '4', '[]', '::1', '2026-10-27 19:49:39'),
(147, 1, 'descriptive_question_created', 'descriptive_question', '5', '[]', '::1', '2026-10-27 19:54:24'),
(148, 1, 'descriptive_question_created', 'descriptive_question', '6', '[]', '::1', '2026-10-27 19:56:13'),
(149, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-10-27 19:57:11'),
(150, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-27 19:57:17'),
(151, 1, 'student_created', 'user', '8', '[]', '::1', '2026-10-27 19:58:04'),
(152, 8, 'login_success', 'user', '8', '[]', '::1', '2026-10-27 19:58:45'),
(153, 8, 'password_changed', 'user', '8', '[]', '::1', '2026-10-27 19:58:50'),
(154, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-27 19:59:34'),
(155, 1, 'exam_updated', 'exam', '5', '{\"exam_pattern\":\"typing\"}', '::1', '2026-10-27 20:00:05'),
(156, 8, 'login_success', 'user', '8', '[]', '::1', '2026-10-27 20:01:50'),
(157, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-27 20:02:23'),
(158, 1, 'exam_updated', 'exam', '5', '{\"exam_pattern\":\"typing\"}', '::1', '2026-10-27 20:03:26'),
(159, 8, 'login_success', 'user', '8', '[]', '::1', '2026-10-27 20:04:12'),
(160, 8, 'exam_submitted', 'attempt', '5', '{\"automatic\":false,\"pending_review\":false}', '::1', '2026-10-27 20:07:36'),
(161, 1, 'login_success', 'user', '1', '[]', '::1', '2026-10-27 20:18:20'),
(162, 1, 'descriptive_answer_reviewed', 'descriptive_answer', '40', '{\"awarded_marks\":2,\"reason\":\"LAN OK WAN NOT ANSWER\"}', '::1', '2026-10-27 20:20:40'),
(163, 1, 'descriptive_answer_reviewed', 'descriptive_answer', '38', '{\"awarded_marks\":5,\"reason\":\"OK\"}', '::1', '2026-10-27 20:21:07'),
(164, 1, 'descriptive_answer_reviewed', 'descriptive_answer', '43', '{\"awarded_marks\":3,\"reason\":\"OK\"}', '::1', '2026-10-27 20:21:22'),
(165, 1, 'result_published', 'result', '8', '[]', '::1', '2026-10-27 20:22:16'),
(166, 8, 'login_success', 'user', '8', '[]', '::1', '2026-10-27 20:22:33'),
(167, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-11-13 15:37:49'),
(168, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-11-13 15:37:58'),
(169, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-11-13 15:38:09'),
(170, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-11-13 15:38:17'),
(171, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-11-13 15:38:27'),
(172, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-11-13 15:38:37'),
(173, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-11-13 15:39:04'),
(174, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-12-25 15:04:50'),
(175, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-12-25 15:04:58'),
(176, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-12-25 15:05:07'),
(177, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"ram\"}', '::1', '2026-12-25 15:05:23'),
(178, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-12-25 15:06:04'),
(179, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"srini\"}', '::1', '2026-12-25 15:09:50'),
(180, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"ram\"}', '::1', '2026-12-25 15:09:57'),
(181, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"ram\"}', '::1', '2026-12-25 15:10:04'),
(182, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"20240\"}', '::1', '2026-12-25 15:10:14'),
(183, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-12-25 15:10:23'),
(184, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-12-25 15:16:25'),
(185, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-12-25 15:17:42'),
(186, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"examadmin\"}', '::1', '2026-12-25 15:21:07'),
(187, NULL, 'login_failure', 'user', NULL, '{\"login_id\":\"admin\"}', '::1', '2026-12-25 15:21:21'),
(188, 9, 'login_success', 'user', '9', '[]', '::1', '2026-12-25 15:22:30'),
(189, 9, 'password_changed', 'user', '9', '[]', '::1', '2026-12-25 15:23:00'),
(190, 9, 'student_password_reset', 'user', '5', '[]', '::1', '2026-12-25 15:23:10'),
(191, 9, 'login_success', 'user', '9', '[]', '::1', '2026-12-25 15:23:55'),
(192, 9, 'settings_updated', 'settings', NULL, '[]', '::1', '2026-12-25 15:24:45');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(10) UNSIGNED NOT NULL,
  `department_name` varchar(160) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `department_name`, `created_at`) VALUES
(1, 'HR DEPART', '2026-10-23 20:30:14'),
(2, 'Computer Science', '2026-10-23 20:42:27'),
(3, 'IT', '2026-10-24 11:38:55');

-- --------------------------------------------------------

--
-- Table structure for table `descriptive_answers`
--

CREATE TABLE `descriptive_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `descriptive_question_id` bigint(20) UNSIGNED NOT NULL,
  `answer_text` longtext NOT NULL,
  `marks_awarded` decimal(8,2) DEFAULT NULL,
  `marking_status` enum('pending_review','auto_marked','teacher_reviewed') NOT NULL DEFAULT 'pending_review',
  `matched_keywords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`matched_keywords`)),
  `marking_explanation` text DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `review_reason` text DEFAULT NULL,
  `saved_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `descriptive_answers`
--

INSERT INTO `descriptive_answers` (`id`, `attempt_id`, `descriptive_question_id`, `answer_text`, `marks_awarded`, `marking_status`, `matched_keywords`, `marking_explanation`, `reviewed_by`, `reviewed_at`, `review_reason`, `saved_at`) VALUES
(1, 3, 1, 'File management device management', 2.00, 'teacher_reviewed', '[\"File management\"]', 'Teacher-reviewed: ok', 1, '2026-10-24 16:00:33', 'ok', '2026-10-24 16:00:33'),
(16, 4, 2, 'Device management   , process mangmt, file managment', 2.00, 'teacher_reviewed', '[]', 'Teacher-reviewed: ok', 1, '2026-10-24 16:10:48', 'ok', '2026-10-24 16:10:48'),
(26, 4, 3, 'devicemanagment , device access, move object assess.', 5.00, 'teacher_reviewed', '[]', 'Teacher-reviewed: okk', 1, '2026-10-27 13:51:49', 'okk', '2026-10-27 13:51:49'),
(38, 5, 4, 'A computer network is a group of interconnected computers that share data and resources.', 5.00, 'teacher_reviewed', '[]', 'Teacher-reviewed: OK', 1, '2026-10-27 20:21:07', 'OK', '2026-10-27 20:21:07'),
(40, 5, 5, 'A network covering a large geographical area, such as multiple cities or countries', 2.00, 'teacher_reviewed', '[]', 'Teacher-reviewed: LAN OK WAN NOT ANSWER', 1, '2026-10-27 20:20:40', 'LAN OK WAN NOT ANSWER', '2026-10-27 20:20:40'),
(43, 5, 6, 'Used to identify a network or device on the public internet', 3.00, 'teacher_reviewed', '[\"identify a network\"]', 'Teacher-reviewed: OK', 1, '2026-10-27 20:21:22', 'OK', '2026-10-27 20:21:22');

-- --------------------------------------------------------

--
-- Table structure for table `descriptive_answer_reviews`
--

CREATE TABLE `descriptive_answer_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `descriptive_answer_id` bigint(20) UNSIGNED NOT NULL,
  `reviewer_user_id` bigint(20) UNSIGNED NOT NULL,
  `previous_marks` decimal(8,2) DEFAULT NULL,
  `awarded_marks` decimal(8,2) NOT NULL,
  `reason` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `descriptive_answer_reviews`
--

INSERT INTO `descriptive_answer_reviews` (`id`, `descriptive_answer_id`, `reviewer_user_id`, `previous_marks`, `awarded_marks`, `reason`, `created_at`) VALUES
(1, 1, 1, 2.00, 2.00, 'ok', '2026-10-24 16:00:16'),
(2, 1, 1, 2.00, 2.00, 'ok', '2026-10-24 16:00:33'),
(3, 16, 1, NULL, 2.00, 'ok', '2026-10-24 16:10:48'),
(4, 26, 1, NULL, 5.00, 'ok', '2026-10-24 16:11:23'),
(5, 26, 1, 5.00, 5.00, 'okk', '2026-10-27 13:51:49'),
(6, 40, 1, 0.00, 2.00, 'LAN OK WAN NOT ANSWER', '2026-10-27 20:20:40'),
(7, 38, 1, 5.00, 5.00, 'OK', '2026-10-27 20:21:07'),
(8, 43, 1, 3.00, 3.00, 'OK', '2026-10-27 20:21:22');

-- --------------------------------------------------------

--
-- Table structure for table `descriptive_questions`
--

CREATE TABLE `descriptive_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `exam_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `question_number` int(10) UNSIGNED NOT NULL,
  `question_text` text NOT NULL,
  `max_marks` decimal(8,2) NOT NULL,
  `accepted_answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`accepted_answers`)),
  `keyword_rules` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`keyword_rules`)),
  `numeric_tolerance` decimal(12,4) DEFAULT NULL,
  `ignore_punctuation` tinyint(1) NOT NULL DEFAULT 1,
  `spelling_tolerance` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `is_archived` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `descriptive_questions`
--

INSERT INTO `descriptive_questions` (`id`, `exam_id`, `subject_id`, `question_number`, `question_text`, `max_marks`, `accepted_answers`, `keyword_rules`, `numeric_tolerance`, `ignore_punctuation`, `spelling_tolerance`, `created_by`, `created_at`, `is_archived`) VALUES
(1, 3, 2, 1, 'Explain five functions of an operating system', 5.00, '[\"Process management\",\"Memory management\",\"File management\"]', '[{\"phrase\":\"File management\",\"marks\":2},{\"phrase\":\"Memory management\",\"marks\":1}]', NULL, 1, 0, 7, '2026-10-24 15:51:55', 0),
(2, 4, 3, 1, 'Explain five functions of an operating system', 5.00, '[\"Process management\"]', '[]', NULL, 1, 0, 1, '2026-10-24 16:03:41', 1),
(3, 4, 3, 2, 'Process management?', 5.00, '[\"Device management\"]', '[]', NULL, 1, 0, 1, '2026-10-24 16:04:32', 1),
(4, 5, 4, 1, 'What is a computer network? Explain any two advantages of computer networking.', 5.00, '[\"A computer network is a group of interconnected computers that share data and resources.\",\"Resource sharing, file sharing, communication.\"]', '[{\"phrase\":\"Resource sharing\",\"marks\":2},{\"phrase\":\"file sharing\",\"marks\":2},{\"phrase\":\"communication\",\"marks\":1}]', NULL, 1, 0, 1, '2026-10-27 19:49:39', 0),
(5, 5, 4, 2, 'Explain the difference between a LAN and a WAN.', 5.00, '[\"LAN: A network covering a small area, such as an office or college.\\r\\nWAN: A network covering a large geographical area, such as multiple cities or countries.\",\"Full forms, coverage area, examples\"]', '[{\"phrase\":\"Full forms\",\"marks\":2},{\"phrase\":\"coverage area\",\"marks\":3}]', NULL, 1, 0, 1, '2026-10-27 19:54:24', 0),
(6, 5, 4, 3, 'What is an IP address? Explain the difference between a public IP address and a private IP address.', 5.00, '[\"An IP address is a logical address used to identify a device on a network\",\"Public IP: Used to identify a network or device on the public internet.\",\"Private IP: Used within private networks, such as home, office, or college networks.\"]', '[{\"phrase\":\"identify a network\",\"marks\":3},{\"phrase\":\"private networks\",\"marks\":2}]', NULL, 1, 0, 1, '2026-10-27 19:56:13', 0);

-- --------------------------------------------------------

--
-- Table structure for table `exams`
--

CREATE TABLE `exams` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(220) NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `exam_pattern` enum('mcq','typing','mixed') NOT NULL DEFAULT 'mcq',
  `start_at` datetime NOT NULL,
  `end_at` datetime NOT NULL,
  `duration_minutes` int(10) UNSIGNED NOT NULL,
  `total_marks` decimal(8,2) NOT NULL,
  `pass_marks` decimal(8,2) NOT NULL DEFAULT 0.00,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `year_level` varchar(40) DEFAULT NULL,
  `status` enum('draft','scheduled','active','closed','evaluated','published') NOT NULL DEFAULT 'scheduled',
  `is_archived` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exams`
--

INSERT INTO `exams` (`id`, `title`, `subject_id`, `exam_pattern`, `start_at`, `end_at`, `duration_minutes`, `total_marks`, `pass_marks`, `department_id`, `year_level`, `status`, `is_archived`, `created_by`, `created_at`) VALUES
(1, 'oct exam', 1, 'mcq', '2026-10-24 12:23:00', '2026-10-24 12:51:00', 30, 20.00, 10.00, NULL, '2025', 'closed', 0, 1, '2026-10-24 11:45:05'),
(2, 'COMPUTER', 2, 'mcq', '2026-10-24 12:54:00', '2026-10-24 14:00:00', 20, 5.00, 5.00, NULL, '2025', 'closed', 0, 1, '2026-10-24 12:55:04'),
(3, 'test1', 2, 'typing', '2026-10-24 15:44:00', '2026-10-24 17:44:00', 30, 20.00, 10.00, NULL, '2025', 'closed', 0, 7, '2026-10-24 15:44:49'),
(4, 'evs', 3, 'mixed', '2026-10-24 16:02:00', '2026-10-24 17:02:00', 30, 20.00, 10.00, NULL, NULL, 'active', 0, 1, '2026-10-24 16:03:05'),
(5, 'MID EXAM', 4, 'typing', '2026-10-27 20:04:00', '2026-10-27 20:21:00', 15, 15.00, 13.00, NULL, '2025', 'active', 0, 1, '2026-10-27 19:47:21');

-- --------------------------------------------------------

--
-- Table structure for table `exam_attempts`
--

CREATE TABLE `exam_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `exam_id` bigint(20) UNSIGNED NOT NULL,
  `student_user_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('in_progress','submitted','evaluated','cancelled') NOT NULL DEFAULT 'in_progress',
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `submitted_at` datetime DEFAULT NULL,
  `marks_obtained` decimal(8,2) DEFAULT NULL,
  `max_marks` decimal(8,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exam_attempts`
--

INSERT INTO `exam_attempts` (`id`, `exam_id`, `student_user_id`, `status`, `started_at`, `submitted_at`, `marks_obtained`, `max_marks`, `created_at`) VALUES
(1, 1, 5, 'submitted', '2026-10-24 12:23:42', '2026-10-24 12:26:47', 1.00, 1.00, '2026-10-24 12:23:42'),
(2, 2, 5, 'submitted', '2026-10-24 13:05:45', '2026-10-24 13:07:33', 2.00, 4.00, '2026-10-24 13:05:45'),
(3, 3, 5, 'evaluated', '2026-10-24 15:54:04', '2026-10-24 15:55:21', 2.00, 9.00, '2026-10-24 15:54:04'),
(4, 4, 5, 'evaluated', '2026-10-24 16:07:25', '2026-10-24 16:08:48', 7.00, 10.00, '2026-10-24 16:07:25'),
(5, 5, 8, 'evaluated', '2026-10-27 20:04:34', '2026-10-27 20:07:36', 10.00, 15.00, '2026-10-27 20:04:34');

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `login_id` varchar(100) NOT NULL,
  `succeeded` tinyint(1) NOT NULL DEFAULT 0,
  `attempted_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `ip_address`, `login_id`, `succeeded`, `attempted_at`) VALUES
(1, '::1', 'admin', 0, '2026-10-23 20:15:10'),
(2, '::1', 'admin', 1, '2026-10-23 20:15:41'),
(3, '::1', 'admin', 1, '2026-10-23 20:23:21'),
(4, '::1', 'REG2026001', 1, '2026-10-23 20:43:57'),
(5, '::1', 'admin', 1, '2026-10-24 11:36:12'),
(6, '::1', 'ARUN', 0, '2026-10-24 11:41:23'),
(7, '::1', 'arun', 0, '2026-10-24 11:41:31'),
(8, '::1', 'arun', 0, '2026-10-24 11:41:45'),
(9, '::1', 'admin', 1, '2026-10-24 11:41:53'),
(10, '::1', 'HYD/24-25/10101', 1, '2026-10-24 11:42:35'),
(11, '::1', 'admin', 1, '2026-10-24 11:43:01'),
(12, '::1', 'HYD/24-25/10101', 1, '2026-10-24 11:45:26'),
(13, '::1', 'admin', 1, '2026-10-24 11:46:01'),
(14, '::1', 'HYD/24-25/10101', 1, '2026-10-24 11:47:31'),
(15, '::1', 'admin', 1, '2026-10-24 11:48:00'),
(16, '::1', 'admin', 1, '2026-10-24 11:58:38'),
(17, '::1', 'HYD/24-25/10101', 1, '2026-10-24 11:59:49'),
(18, '::1', 'admin', 1, '2026-10-24 12:00:58'),
(19, '::1', 'admin', 1, '2026-10-24 12:13:38'),
(20, '::1', 'HYD/24-25/10101', 1, '2026-10-24 12:14:40'),
(21, '::1', 'admin', 1, '2026-10-24 12:21:11'),
(22, '::1', 'HYD/24-25/10101', 1, '2026-10-24 12:23:38'),
(23, '::1', 'HYD/24-25/10101', 1, '2026-10-24 12:26:37'),
(24, '::1', 'admin', 1, '2026-10-24 12:27:13'),
(25, '::1', 'HYD/24-25/10101', 1, '2026-10-24 12:28:11'),
(26, '::1', 'admin', 1, '2026-10-24 12:35:47'),
(27, '::1', 'HYD/24-25/10101', 1, '2026-10-24 12:36:27'),
(28, '::1', 'admin', 1, '2026-10-24 12:37:15'),
(29, '::1', 'admin', 1, '2026-10-24 12:43:38'),
(30, '::1', 'admin', 1, '2026-10-24 12:50:05'),
(31, '::1', 'HYD/24-25/10101', 1, '2026-10-24 12:55:36'),
(32, '::1', 'admin', 1, '2026-10-24 12:59:01'),
(33, '::1', 'HYD/24-25/10101', 1, '2026-10-24 13:00:27'),
(34, '::1', 'admin', 1, '2026-10-24 13:00:53'),
(35, '::1', 'HYD/24-25/10101', 1, '2026-10-24 13:01:20'),
(36, '::1', 'admin', 0, '2026-10-24 13:02:00'),
(37, '::1', 'admin', 1, '2026-10-24 13:02:11'),
(38, '::1', 'admin', 1, '2026-10-24 13:05:12'),
(39, '::1', 'HYD/24-25/10101', 1, '2026-10-24 13:05:37'),
(40, '::1', 'admin', 1, '2026-10-24 13:07:45'),
(41, '::1', 'HYD/24-25/10101', 1, '2026-10-24 13:08:19'),
(42, '::1', 'admin', 1, '2026-10-24 13:08:36'),
(43, '::1', 'HYD/24-25/10101', 1, '2026-10-24 13:09:00'),
(44, '::1', 'admin', 1, '2026-10-24 13:17:45'),
(45, '::1', 'admin', 1, '2026-10-24 13:27:12'),
(46, '::1', '20240', 0, '2026-10-24 13:33:38'),
(47, '::1', 'admin', 1, '2026-10-24 13:33:46'),
(48, '::1', 'mari', 0, '2026-10-24 13:35:17'),
(49, '::1', 'admin', 1, '2026-10-24 13:35:30'),
(50, '::1', 'mari', 0, '2026-10-24 13:42:35'),
(51, '::1', 'admin', 1, '2026-10-24 13:42:52'),
(52, '::1', '20240', 1, '2026-10-24 13:43:34'),
(53, '::1', 'admin', 1, '2026-10-24 13:44:33'),
(54, '::1', 'srini', 0, '2026-10-24 13:46:05'),
(55, '::1', '1003', 1, '2026-10-24 13:46:10'),
(56, '::1', 'admin', 1, '2026-10-24 15:35:57'),
(57, '::1', 'admin', 1, '2026-10-24 15:37:06'),
(58, '::1', 'srini', 0, '2026-10-24 15:38:26'),
(59, '::1', '1003', 1, '2026-10-24 15:38:31'),
(60, '::1', 'HYD/24-25/10101', 1, '2026-10-24 15:54:00'),
(61, '::1', 'admin', 1, '2026-10-24 15:55:46'),
(62, '::1', 'admin', 1, '2026-10-24 16:05:43'),
(63, '::1', 'HYD/24-25/10101', 1, '2026-10-24 16:06:23'),
(64, '::1', 'admin', 1, '2026-10-24 16:06:46'),
(65, '::1', 'HYD/24-25/10101', 1, '2026-10-24 16:07:18'),
(66, '::1', 'admin', 1, '2026-10-24 16:09:06'),
(67, '::1', 'HYD/24-25/10101', 1, '2026-10-24 16:12:39'),
(68, '::1', '1003', 1, '2026-10-24 16:18:37'),
(69, '::1', 'admin', 1, '2026-10-27 13:32:07'),
(70, '::1', 'admin', 1, '2026-10-27 13:52:21'),
(71, '::1', 'admin', 1, '2026-10-27 16:24:24'),
(72, '::1', 'admin', 1, '2026-10-27 19:36:54'),
(73, '::1', 'admin', 0, '2026-10-27 19:57:11'),
(74, '::1', 'admin', 1, '2026-10-27 19:57:17'),
(75, '::1', 'HYD/24-25/10102', 1, '2026-10-27 19:58:45'),
(76, '::1', 'admin', 1, '2026-10-27 19:59:34'),
(77, '::1', 'HYD/24-25/10102', 1, '2026-10-27 20:01:50'),
(78, '::1', 'admin', 1, '2026-10-27 20:02:23'),
(79, '::1', 'HYD/24-25/10102', 1, '2026-10-27 20:04:12'),
(80, '::1', 'admin', 1, '2026-10-27 20:18:20'),
(81, '::1', 'HYD/24-25/10102', 1, '2026-10-27 20:22:33'),
(82, '::1', 'admin', 0, '2026-11-13 15:37:49'),
(83, '::1', 'admin', 0, '2026-11-13 15:37:58'),
(84, '::1', 'admin', 0, '2026-11-13 15:38:09'),
(85, '::1', 'admin', 0, '2026-11-13 15:38:17'),
(86, '::1', 'admin', 0, '2026-11-13 15:38:27'),
(87, '::1', 'admin', 0, '2026-11-13 15:38:37'),
(88, '::1', 'admin', 0, '2026-11-13 15:39:04'),
(89, '::1', 'admin', 0, '2026-12-25 15:04:50'),
(90, '::1', 'admin', 0, '2026-12-25 15:04:58'),
(91, '::1', 'admin', 0, '2026-12-25 15:05:07'),
(92, '::1', 'ram', 0, '2026-12-25 15:05:23'),
(93, '::1', 'admin', 0, '2026-12-25 15:06:04'),
(94, '::1', 'srini', 0, '2026-12-25 15:09:50'),
(95, '::1', 'ram', 0, '2026-12-25 15:09:57'),
(96, '::1', 'ram', 0, '2026-12-25 15:10:04'),
(97, '::1', '20240', 0, '2026-12-25 15:10:14'),
(98, '::1', 'admin', 0, '2026-12-25 15:10:23'),
(99, '::1', 'admin', 0, '2026-12-25 15:16:25'),
(100, '::1', 'admin', 0, '2026-12-25 15:17:42'),
(101, '::1', 'examadmin', 0, '2026-12-25 15:21:07'),
(102, '::1', 'admin', 0, '2026-12-25 15:21:21'),
(103, '::1', 'examadmin', 1, '2026-12-25 15:22:30'),
(104, '::1', 'examadmin', 1, '2026-12-25 15:23:55');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `question_text` text NOT NULL,
  `option_a` text NOT NULL,
  `option_b` text NOT NULL,
  `option_c` text NOT NULL,
  `option_d` text NOT NULL,
  `correct_option` enum('A','B','C','D') NOT NULL,
  `marks` decimal(8,2) NOT NULL DEFAULT 1.00,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `is_archived` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `subject_id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_option`, `marks`, `created_by`, `created_at`, `is_archived`) VALUES
(1, 1, 'TAMIL LANGUAGE NUMBER', '89', '50', '45', '1000', 'D', 1.00, 1, '2026-10-24 11:41:05', 0),
(2, 2, 'What is the full form of CPU?', 'Central Processing Unit', 'Computer Processing User', 'Central Program Unit', 'Control Processing Unit', 'A', 1.00, 1, '2026-10-24 12:51:17', 0),
(3, 2, 'Which device is used to input text into a computer?', 'Monitor', 'Keyboard', 'Printer', 'Speaker', 'B', 1.00, 1, '2026-10-24 12:52:11', 0),
(4, 2, 'Which of the following is an operating system?', 'MS Word', 'Google Chrome', 'Windows', 'Photoshop', 'C', 1.00, 1, '2026-10-24 12:53:00', 0),
(5, 2, 'What is the full form of RAM?', 'Read Access Memory', 'Random Access Memory', 'Run Access Memory', 'Read Application Memory', 'B', 1.00, 1, '2026-10-24 12:53:52', 0);

-- --------------------------------------------------------

--
-- Table structure for table `results`
--

CREATE TABLE `results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `exam_id` bigint(20) UNSIGNED NOT NULL,
  `student_user_id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `marks_obtained` decimal(8,2) NOT NULL DEFAULT 0.00,
  `max_marks` decimal(8,2) NOT NULL DEFAULT 0.00,
  `percentage` decimal(6,2) NOT NULL DEFAULT 0.00,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `published_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `results`
--

INSERT INTO `results` (`id`, `exam_id`, `student_user_id`, `attempt_id`, `marks_obtained`, `max_marks`, `percentage`, `is_published`, `published_at`, `created_at`) VALUES
(1, 1, 5, 1, 1.00, 1.00, 100.00, 1, '2026-10-24 12:27:51', '2026-10-24 12:26:47'),
(2, 2, 5, 2, 2.00, 4.00, 50.00, 1, '2026-10-24 13:08:40', '2026-10-24 13:07:33'),
(3, 3, 5, 3, 2.00, 9.00, 22.22, 1, '2026-10-24 16:12:26', '2026-10-24 15:55:21'),
(6, 4, 5, 4, 7.00, 10.00, 70.00, 0, NULL, '2026-10-24 16:11:23'),
(8, 5, 8, 5, 10.00, 15.00, 66.67, 1, '2026-10-27 20:22:16', '2026-10-27 20:07:36');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` mediumtext NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_key`, `setting_value`, `updated_at`) VALUES
('accent_color', '#ffc20e', '2026-12-25 15:24:45'),
('contact_email', '', '2026-12-25 15:24:45'),
('exam_rules', 'Use your own login. Read each question carefully. Do not refresh repeatedly or close the browser during an exam. Submit before the timer expires. Contact the examination office if a technical issue occurs.', '2026-12-25 15:24:45'),
('footer_text', 'Powered by College Cycle Test Portal', '2026-12-25 15:24:45'),
('institution_name', 'College Cycle Test Portal', '2026-12-25 15:24:45'),
('logo_path', 'uploads/logo_856b7243eeda2a04.png', '2026-12-25 15:24:45'),
('portal_description', 'Monthly cycle test examination portal', '2026-12-25 15:24:45'),
('primary_color', '#e31825', '2026-12-25 15:24:45'),
('privacy_policy', 'This portal uses student information only for authorized academic examination purposes. Contact the institution for questions about data handling.', '2026-12-25 15:24:45');

-- --------------------------------------------------------

--
-- Table structure for table `student_profiles`
--

CREATE TABLE `student_profiles` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `register_number` varchar(100) NOT NULL,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `year_level` varchar(40) DEFAULT NULL,
  `section_name` varchar(80) DEFAULT NULL,
  `course_name` varchar(160) DEFAULT NULL,
  `semester` varchar(40) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `phone` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_profiles`
--

INSERT INTO `student_profiles` (`user_id`, `register_number`, `department_id`, `year_level`, `section_name`, `course_name`, `semester`, `email`, `phone`) VALUES
(2, 'REG1010', 1, '2025', '2025', NULL, NULL, NULL, NULL),
(3, 'REG2026001', 2, '1', 'A', NULL, NULL, NULL, NULL),
(4, 'REG2026002', 2, '2', 'b', NULL, NULL, NULL, NULL),
(5, 'HYD/24-25/10101', 3, '2025', '2025', NULL, NULL, NULL, NULL),
(8, 'HYD/24-25/10102', 3, '2025', '2025', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(10) UNSIGNED NOT NULL,
  `subject_name` varchar(180) NOT NULL,
  `subject_code` varchar(80) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `subject_name`, `subject_code`, `is_active`, `created_at`) VALUES
(1, 'TAMIL', '101', 1, '2026-10-23 20:18:38'),
(2, 'COMPUTER', '102', 1, '2026-10-24 12:50:24'),
(3, 'EVS', '103', 1, '2026-10-24 12:59:21'),
(4, 'NETWORK', '501', 1, '2026-10-27 19:38:10');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `login_id` varchar(100) NOT NULL,
  `display_name` varchar(180) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('super_admin','exam_admin','teacher','student') NOT NULL DEFAULT 'student',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `login_id`, `display_name`, `password_hash`, `role`, `is_active`, `must_change_password`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin', '$2y$10$fEVvo4n32aXUdLz6r/2D2OCH95gFYeNTsRc0n8qQl5/PuUeUzesOW', 'super_admin', 1, 0, '2026-10-23 20:13:06', '2026-10-23 20:16:13'),
(2, 'REG1010', 'ram', '$2y$10$bcOrsH.4WLCRAnr3XIQJo.nKm5FeqWTm/qCs1LUIrZUsf6svBHiI.', 'student', 1, 1, '2026-10-23 20:30:14', '2026-10-23 20:30:14'),
(3, 'REG2026001', 'karthi', '$2y$10$d6ZAFYOLywS8O8QQ6f32s.Kydro1kT5KtklxS/TBIN5Aq2aGJQg.C', 'student', 1, 0, '2026-10-23 20:42:27', '2026-10-23 20:44:15'),
(4, 'REG2026002', 'ram', '$2y$10$3nciDwUGhr3Fmfxld3ZCUeUeGx5wjY9JSjPUTFghN0OHHOjTBgzjO', 'student', 1, 1, '2026-10-23 20:42:27', '2026-10-23 20:42:27'),
(5, 'HYD/24-25/10101', 'arun', '$2y$10$JJVOWimag/ANuG9XGGyq/.rEQqW96KjfYoDHfF.l1NG6kh7YNRyUW', 'student', 1, 1, '2026-10-24 11:38:55', '2026-12-25 15:23:10'),
(6, '20240', 'mari', '$2y$10$bBGHsa89oLsWD3AV45P2buP8xb/HmiLjLJOR3o1XvWf6dHSIqbfm6', 'teacher', 1, 0, '2026-10-24 13:33:20', '2026-10-24 13:43:41'),
(7, '1003', 'srini', '$2y$10$1mPmbmi2KNhCNIBidbm4W.5As2M7f3bH1y3/0ANfbuSwt1cwoGH6a', 'exam_admin', 1, 0, '2026-10-24 13:45:26', '2026-10-24 13:46:13'),
(8, 'HYD/24-25/10102', 'SURESH', '$2y$10$BxD7nQvumPzs1Yoil8RdKuE2073H0TzdqIOWp8gqhv2EmZuyhIqvW', 'student', 1, 0, '2026-10-27 19:58:04', '2026-10-27 19:58:50'),
(9, 'examadmin', 'examadmin', '$2y$10$m3ZmGxygjThj9NbdsQwc3uDafPu6pxChrRe8zmFeaBgdUeveulZWm', 'super_admin', 1, 0, '2026-12-25 15:22:06', '2026-12-25 15:23:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attempt_answers`
--
ALTER TABLE `attempt_answers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_attempt_question` (`attempt_id`,`question_id`),
  ADD KEY `fk_answer_question` (`question_id`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_audit_actor` (`actor_user_id`),
  ADD KEY `idx_audit_created` (`created_at`),
  ADD KEY `idx_audit_action` (`action`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `department_name` (`department_name`);

--
-- Indexes for table `descriptive_answers`
--
ALTER TABLE `descriptive_answers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_descriptive_attempt_question` (`attempt_id`,`descriptive_question_id`),
  ADD KEY `fk_descriptive_answer_question` (`descriptive_question_id`),
  ADD KEY `fk_descriptive_answer_reviewer` (`reviewed_by`),
  ADD KEY `idx_descriptive_answer_status` (`marking_status`,`descriptive_question_id`);

--
-- Indexes for table `descriptive_answer_reviews`
--
ALTER TABLE `descriptive_answer_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_descriptive_review_user` (`reviewer_user_id`),
  ADD KEY `idx_descriptive_review_answer` (`descriptive_answer_id`,`created_at`);

--
-- Indexes for table `descriptive_questions`
--
ALTER TABLE `descriptive_questions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_descriptive_exam_number` (`exam_id`,`question_number`),
  ADD KEY `fk_descriptive_subject` (`subject_id`),
  ADD KEY `fk_descriptive_creator` (`created_by`),
  ADD KEY `idx_descriptive_exam_subject` (`exam_id`,`subject_id`);

--
-- Indexes for table `exams`
--
ALTER TABLE `exams`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_exam_department` (`department_id`),
  ADD KEY `fk_exam_creator` (`created_by`),
  ADD KEY `idx_exam_schedule` (`status`,`start_at`,`end_at`),
  ADD KEY `idx_exam_subject` (`subject_id`);

--
-- Indexes for table `exam_attempts`
--
ALTER TABLE `exam_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_attempt_exam_student` (`exam_id`,`student_user_id`),
  ADD KEY `idx_attempt_student` (`student_user_id`,`status`),
  ADD KEY `idx_attempt_exam_status` (`exam_id`,`status`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_login_attempts` (`ip_address`,`attempted_at`,`succeeded`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_question_creator` (`created_by`),
  ADD KEY `idx_questions_subject` (`subject_id`,`id`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attempt_id` (`attempt_id`),
  ADD UNIQUE KEY `uq_result_exam_student` (`exam_id`,`student_user_id`),
  ADD KEY `fk_result_student` (`student_user_id`),
  ADD KEY `idx_result_published` (`is_published`,`exam_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `register_number` (`register_number`),
  ADD KEY `idx_profile_group` (`department_id`,`year_level`,`section_name`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subject_code` (`subject_code`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `login_id` (`login_id`),
  ADD KEY `idx_users_role_active` (`role`,`is_active`),
  ADD KEY `idx_users_name` (`display_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attempt_answers`
--
ALTER TABLE `attempt_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `descriptive_answers`
--
ALTER TABLE `descriptive_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `descriptive_answer_reviews`
--
ALTER TABLE `descriptive_answer_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `descriptive_questions`
--
ALTER TABLE `descriptive_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `exams`
--
ALTER TABLE `exams`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `exam_attempts`
--
ALTER TABLE `exam_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=105;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attempt_answers`
--
ALTER TABLE `attempt_answers`
  ADD CONSTRAINT `fk_answer_attempt` FOREIGN KEY (`attempt_id`) REFERENCES `exam_attempts` (`id`),
  ADD CONSTRAINT `fk_answer_question` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`);

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_actor` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `descriptive_answers`
--
ALTER TABLE `descriptive_answers`
  ADD CONSTRAINT `fk_descriptive_answer_attempt` FOREIGN KEY (`attempt_id`) REFERENCES `exam_attempts` (`id`),
  ADD CONSTRAINT `fk_descriptive_answer_question` FOREIGN KEY (`descriptive_question_id`) REFERENCES `descriptive_questions` (`id`),
  ADD CONSTRAINT `fk_descriptive_answer_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `descriptive_answer_reviews`
--
ALTER TABLE `descriptive_answer_reviews`
  ADD CONSTRAINT `fk_descriptive_review_answer` FOREIGN KEY (`descriptive_answer_id`) REFERENCES `descriptive_answers` (`id`),
  ADD CONSTRAINT `fk_descriptive_review_user` FOREIGN KEY (`reviewer_user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `descriptive_questions`
--
ALTER TABLE `descriptive_questions`
  ADD CONSTRAINT `fk_descriptive_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_descriptive_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`id`),
  ADD CONSTRAINT `fk_descriptive_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`);

--
-- Constraints for table `exams`
--
ALTER TABLE `exams`
  ADD CONSTRAINT `fk_exam_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_exam_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_exam_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`);

--
-- Constraints for table `exam_attempts`
--
ALTER TABLE `exam_attempts`
  ADD CONSTRAINT `fk_attempt_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`id`),
  ADD CONSTRAINT `fk_attempt_student` FOREIGN KEY (`student_user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `fk_question_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_question_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`);

--
-- Constraints for table `results`
--
ALTER TABLE `results`
  ADD CONSTRAINT `fk_result_attempt` FOREIGN KEY (`attempt_id`) REFERENCES `exam_attempts` (`id`),
  ADD CONSTRAINT `fk_result_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`id`),
  ADD CONSTRAINT `fk_result_student` FOREIGN KEY (`student_user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD CONSTRAINT `fk_profile_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_profile_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
