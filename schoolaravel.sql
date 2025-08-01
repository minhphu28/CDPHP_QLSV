-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th7 29, 2025 lúc 09:10 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `schoolaravel`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `class_id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `attendence_date` date NOT NULL,
  `attendence_status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `diem`
--

CREATE TABLE `diem` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED NOT NULL,
  `diem_tx` double(8,2) DEFAULT NULL,
  `diem_gk` double(8,2) DEFAULT NULL,
  `diem_hk` double(8,2) DEFAULT NULL,
  `tb` double(8,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `diem`
--

INSERT INTO `diem` (`id`, `teacher_id`, `student_id`, `subject_id`, `diem_tx`, `diem_gk`, `diem_hk`, `tb`, `created_at`, `updated_at`) VALUES
(1, 2, 8, 1, 8.25, 5.00, 9.00, 7.42, '2025-07-26 07:18:24', '2025-07-26 07:22:48'),
(2, 2, 5, 1, 10.00, 5.00, 8.00, 7.33, '2025-07-26 07:24:10', '2025-07-26 08:18:50'),
(3, 2, 3, 4, 8.00, 8.00, 7.00, 7.50, '2025-07-26 07:24:37', '2025-07-26 07:25:09'),
(4, 2, 2, 1, 8.25, 7.00, 4.00, 5.71, '2025-07-26 08:17:02', '2025-07-26 08:17:02'),
(5, 3, 2, 2, 7.00, 8.00, 9.00, 8.33, '2025-07-26 08:20:23', '2025-07-26 08:20:23');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `grades`
--

CREATE TABLE `grades` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED NOT NULL,
  `class_numeric` bigint(20) UNSIGNED NOT NULL,
  `class_name` varchar(255) NOT NULL,
  `class_description` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `grades`
--

INSERT INTO `grades` (`id`, `teacher_id`, `class_numeric`, `class_name`, `class_description`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'One', 'class one', NULL, NULL),
(2, 2, 1, 'CD23CT1', 'Mô tả CD23CT1', '2025-07-24 22:30:22', '2025-07-24 22:30:22'),
(3, 3, 1, 'CD23CT2', 'Mô tả lớp học 2', '2025-07-24 22:30:43', '2025-07-24 22:30:43'),
(4, 4, 1, 'CD23CT3', 'Mô tả lớp học 3', '2025-07-24 22:31:16', '2025-07-24 22:31:16');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `grade_subject`
--

CREATE TABLE `grade_subject` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `grade_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `grade_subject`
--

INSERT INTO `grade_subject` (`id`, `grade_id`, `subject_id`, `created_at`, `updated_at`) VALUES
(1, 4, 9, NULL, NULL),
(2, 4, 8, NULL, NULL),
(3, 4, 7, NULL, NULL),
(4, 3, 6, NULL, NULL),
(5, 3, 5, NULL, NULL),
(6, 3, 4, NULL, NULL),
(7, 2, 3, NULL, NULL),
(8, 2, 2, NULL, NULL),
(11, 2, 1, NULL, NULL),
(12, 2, 4, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_05_14_114748_create_permission_tables', 1),
(4, '2019_05_15_180937_create_students_table', 1),
(5, '2019_05_15_181154_create_parents_table', 1),
(6, '2019_05_15_181254_create_teachers_table', 1),
(7, '2019_05_15_181552_create_grades_table', 1),
(8, '2019_05_16_174745_create_subjects_table', 1),
(9, '2019_05_16_175620_create_grade_subject_table', 1),
(10, '2019_05_17_133226_create_attendances_table', 1),
(11, '2025_07_25_060352_create_diem_table', 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` int(10) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` int(10) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\User', 1),
(2, 'App\\User', 2),
(2, 'App\\User', 5),
(2, 'App\\User', 6),
(2, 'App\\User', 7),
(3, 'App\\User', 3),
(3, 'App\\User', 8),
(3, 'App\\User', 9),
(3, 'App\\User', 10),
(3, 'App\\User', 11),
(3, 'App\\User', 12),
(3, 'App\\User', 13),
(4, 'App\\User', 4),
(4, 'App\\User', 14),
(4, 'App\\User', 15),
(4, 'App\\User', 16),
(4, 'App\\User', 17),
(4, 'App\\User', 18),
(4, 'App\\User', 19),
(4, 'App\\User', 20),
(4, 'App\\User', 21),
(4, 'App\\User', 22);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `parents`
--

CREATE TABLE `parents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `gender` enum('male','female') NOT NULL,
  `phone` varchar(255) NOT NULL,
  `current_address` varchar(255) NOT NULL,
  `permanent_address` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `parents`
--

INSERT INTO `parents` (`id`, `user_id`, `gender`, `phone`, `current_address`, `permanent_address`, `created_at`, `updated_at`) VALUES
(1, 3, 'male', '0147854545', '46 Custer Street', '46 Custer Street', '2025-07-24 07:52:53', NULL),
(2, 8, 'male', '0123456789', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:33:43', '2025-07-24 22:33:43'),
(3, 9, 'female', '0123456789', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:34:30', '2025-07-24 22:34:30'),
(4, 10, 'male', '0123456789', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:35:32', '2025-07-24 22:35:32'),
(5, 11, 'male', '0123456789', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:36:25', '2025-07-24 22:36:25'),
(6, 12, 'female', '0123456789', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:37:43', '2025-07-24 22:37:43'),
(7, 13, 'female', '0123456789', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:38:17', '2025-07-24 22:38:17');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `permissions`
--

CREATE TABLE `permissions` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2025-07-24 07:52:52', '2025-07-24 07:52:52'),
(2, 'Teacher', 'web', '2025-07-24 07:52:52', '2025-07-24 07:52:52'),
(3, 'Parent', 'web', '2025-07-24 07:52:52', '2025-07-24 07:52:52'),
(4, 'Student', 'web', '2025-07-24 07:52:52', '2025-07-24 07:52:52');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `students`
--

CREATE TABLE `students` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED NOT NULL,
  `class_id` bigint(20) UNSIGNED NOT NULL,
  `roll_number` bigint(20) UNSIGNED NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `phone` varchar(255) NOT NULL,
  `dateofbirth` date NOT NULL,
  `current_address` varchar(255) NOT NULL,
  `permanent_address` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `students`
--

INSERT INTO `students` (`id`, `user_id`, `parent_id`, `class_id`, `roll_number`, `gender`, `phone`, `dateofbirth`, `current_address`, `permanent_address`, `created_at`, `updated_at`) VALUES
(1, 4, 1, 1, 1, 'male', '7801256654', '2007-04-11', '103 Pine Tree Lane', '103 Pine Tree Lane', '2025-07-24 07:52:53', NULL),
(2, 14, 2, 2, 1, 'male', '0327645605', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:39:51', '2025-07-24 22:39:51'),
(3, 15, 3, 3, 2, 'male', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:40:41', '2025-07-24 22:40:41'),
(4, 16, 4, 4, 3, 'male', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:42:02', '2025-07-24 22:42:02'),
(5, 17, 5, 2, 4, 'male', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:42:58', '2025-07-24 22:42:58'),
(6, 18, 6, 3, 5, 'male', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:43:58', '2025-07-24 22:43:58'),
(7, 19, 7, 4, 6, 'male', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:45:24', '2025-07-24 22:45:24'),
(8, 20, 2, 2, 7, 'male', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:46:58', '2025-07-24 22:46:58'),
(9, 21, 3, 3, 8, 'male', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:48:07', '2025-07-24 22:48:07'),
(10, 22, 4, 4, 9, 'male', '0123456789', '2025-07-02', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:48:53', '2025-07-24 22:48:53');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `subjects`
--

CREATE TABLE `subjects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `subject_code` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `subjects`
--

INSERT INTO `subjects` (`id`, `name`, `slug`, `subject_code`, `teacher_id`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Tin Học', 'tin-hoc', 1, 2, 'Môn Tin Học', '2025-07-24 22:24:53', '2025-07-24 22:24:53'),
(2, 'Cấu Trúc Máy Tính', 'cau-truc-may-tinh', 2, 3, 'Môn Cấu trúc máy tính', '2025-07-24 22:25:30', '2025-07-24 22:25:30'),
(3, 'Cơ sở lập trình', 'co-so-lap-trinh', 3, 4, 'Môn cơ sở lập trình', '2025-07-24 22:26:01', '2025-07-24 22:26:01'),
(4, 'Cơ sở dữ liệu', 'co-so-du-lieu', 4, 2, 'Mô tả cơ sở dữ liệu', '2025-07-24 22:26:34', '2025-07-24 22:26:34'),
(5, 'Thiết kế đồ họa', 'thiet-ke-do-hoa', 5, 3, 'Mô tả thiết kế đồ họa', '2025-07-24 22:27:10', '2025-07-24 22:27:10'),
(6, 'Lập trình hướng đối tượng', 'lap-trinh-huong-doi-tuong', 6, 4, 'Mô tả lập trình hướng đối tượng', '2025-07-24 22:27:47', '2025-07-24 22:27:47'),
(7, 'Thiết kế web', 'thiet-ke-web', 7, 2, 'Mô tả thiết kế web', '2025-07-24 22:28:13', '2025-07-24 22:28:13'),
(8, 'Pháp luật', 'phap-luat', 8, 3, 'Mô tả pháp luật', '2025-07-24 22:28:41', '2025-07-24 22:28:41'),
(9, 'Lập trình PHP', 'lap-trinh-php', 9, 4, 'Mô tả lập trình PHP', '2025-07-24 22:29:09', '2025-07-24 22:29:09');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `teachers`
--

CREATE TABLE `teachers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `phone` varchar(255) NOT NULL,
  `dateofbirth` date NOT NULL,
  `current_address` varchar(255) NOT NULL,
  `permanent_address` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `teachers`
--

INSERT INTO `teachers` (`id`, `user_id`, `gender`, `phone`, `dateofbirth`, `current_address`, `permanent_address`, `created_at`, `updated_at`) VALUES
(1, 2, 'male', '6969540014', '1990-04-11', '63 Walnut Hill Drive', '385 Emma Street', '2025-07-24 07:52:53', NULL),
(2, 5, 'male', '0123456789', '2025-07-01', 'Địa chỉ gv1', 'Địa chỉ gv1', '2025-07-24 22:21:54', '2025-07-24 22:21:54'),
(3, 6, 'female', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:22:45', '2025-07-24 22:22:45'),
(4, 7, 'male', '0123456789', '2025-07-01', 'Địa chỉ', 'Địa chỉ', '2025-07-24 22:23:25', '2025-07-24 22:23:25');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `profile_picture` varchar(255) NOT NULL DEFAULT 'avatar.png',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `profile_picture`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@mail.com', NULL, '$2y$10$gKVM7/PSLXAergwzR.6XW.a4MU41Wvk.rxO.B6pI9UXJwMhZTFHYO', 'avatar.png', NULL, '2025-07-24 07:52:52', '2025-07-24 07:52:52'),
(2, 'Teacher', 'teacher@mail.com', NULL, '$2y$10$gKVM7/PSLXAergwzR.6XW.a4MU41Wvk.rxO.B6pI9UXJwMhZTFHYO', 'avatar.png', NULL, '2025-07-24 07:52:52', '2025-07-24 07:52:52'),
(3, 'Parent', 'parent@mail.com', NULL, '$2y$10$gKVM7/PSLXAergwzR.6XW.a4MU41Wvk.rxO.B6pI9UXJwMhZTFHYO', 'avatar.png', NULL, '2025-07-24 07:52:52', '2025-07-24 07:52:52'),
(4, 'Student', 'student@mail.com', NULL, '$2y$10$gKVM7/PSLXAergwzR.6XW.a4MU41Wvk.rxO.B6pI9UXJwMhZTFHYO', 'avatar.png', NULL, '2025-07-24 07:52:53', '2025-07-24 07:52:53'),
(5, 'GV1. Lê Văn A', 'gv1@gmail.com', NULL, '$2y$10$aUmi2xByxmpG53kThMxVVe8QWg/gyslEoj6vtq3gnowGj94UNYmye', 'gv1-le-van-a-5.jpg', NULL, '2025-07-24 22:21:54', '2025-07-24 22:21:54'),
(6, 'GV2. Lê Văn B', 'gv2@gmail.com', NULL, '$2y$10$rZim.l7PNjaoL6sfGAtGOO1XqL6EuTkX7e8DZFqGPE0UXTOzQYMbO', 'gv2-le-van-b-6.jpg', NULL, '2025-07-24 22:22:45', '2025-07-24 22:22:45'),
(7, 'GV3. Lê Văn C', 'gv3@gmail.com', NULL, '$2y$10$W.OLbLuAfFKk8LVurO9SL.dPJWpgUuJtrmfzHWqz/GEHnKAYVm8gy', 'gv3-le-van-c-7.jpg', NULL, '2025-07-24 22:23:25', '2025-07-24 22:23:25'),
(8, 'PH1. Nguyễn Minh A', 'ph1@gmail.com', NULL, '$2y$10$M4sgMKDwze6oIDBWUkGP2uqtkbGXZ6bH8dCHnCKEeI92IB6pPYZLe', 'ph1-nguyen-minh-a-8.jpg', NULL, '2025-07-24 22:33:43', '2025-07-24 22:33:43'),
(9, 'PH2. Nguyễn Minh B', 'ph2@gmail.com', NULL, '$2y$10$EF95Oceb49HF1w18rMHmWeTWaOTRAVu9A3lnS2zGEXAtzXpKJz94q', 'ph2-nguyen-minh-b-9.jpg', NULL, '2025-07-24 22:34:30', '2025-07-24 22:34:30'),
(10, 'PH3. Nguyễn Minh C', 'ph3@gmail.com', NULL, '$2y$10$GO1f7hgBwCwVjvFRAOlb1ezN5CiocGs/mSA5xHsr92xSQC3A8PVE2', 'avatar.png', NULL, '2025-07-24 22:35:32', '2025-07-24 22:35:32'),
(11, 'PH4. Nguyễn Minh D', 'ph4@gmail.com', NULL, '$2y$10$IhyFxM22zuSrdbI6btSw4.wgz.cZwe4IWzifmnCAF7sA31WvxfU3a', 'avatar.png', NULL, '2025-07-24 22:36:25', '2025-07-24 22:37:01'),
(12, 'PH5. Nguyễn Minh E', 'ph5@gmail.com', NULL, '$2y$10$a4iyIInCVZKwePn1ijQsgOXWAWsXCdLEX94JQIl7WjteTEyF.YcTu', 'avatar.png', NULL, '2025-07-24 22:37:43', '2025-07-24 22:37:43'),
(13, 'PH6. Nguyễn Minh F', 'ph6@gmail.com', NULL, '$2y$10$.aoDz8buek7PCpjhuXzk.uTYyzvjccF5Cf8.JDRxsPuxH8zB3znO.', 'avatar.png', NULL, '2025-07-24 22:38:17', '2025-07-24 22:38:17'),
(14, 'SV1. Nguyễn Văn A', 'sv1@gmail.com', NULL, '$2y$10$qroUbS9P5/J5XVGdtosoGuF3aRVUTXN52/JF4AEfwK7/n.W/FFsqK', 'avatar.png', NULL, '2025-07-24 22:39:51', '2025-07-24 22:39:51'),
(15, 'SV2. Nguyễn Văn B', 'sv2@gmail.com', NULL, '$2y$10$V.xF8JG7J.fGuPuh.17DoOv0TEnCWPIhYrAphCygGhCETxfb8DimC', 'avatar.png', NULL, '2025-07-24 22:40:41', '2025-07-24 22:40:41'),
(16, 'SV3. Nguyễn Văn C', 'sv3@gmail.com', NULL, '$2y$10$Ad9zjBHe/Ng0iiMiOBguleJ4LWD5IDhrRoaRk32Ztyz3lJcLopgnG', 'avatar.png', NULL, '2025-07-24 22:42:02', '2025-07-24 22:42:02'),
(17, 'SV4. Nguyễn Văn D', 'sv4@gmail.com', NULL, '$2y$10$oa3kdP7mUZxXMyqQ57rhbun598pwey6gHZ5YcSF3uk6eorq9nowGG', 'avatar.png', NULL, '2025-07-24 22:42:58', '2025-07-24 22:42:58'),
(18, 'SV5. Nguyễn Văn E', 'sv5@gmail.com', NULL, '$2y$10$T04meoE2TrBc54cWm8l3J.ypuJazcVmdDRi2o0P/R4ps8J1uoK3CG', 'avatar.png', NULL, '2025-07-24 22:43:58', '2025-07-24 22:43:58'),
(19, 'SV6. Nguyễn Văn F', 'sv6@gmail.com', NULL, '$2y$10$/krESEf7NS119kCfXwgFGu1hheq8KenyfuWSyqzmxJHTbykOcM7fi', 'avatar.png', NULL, '2025-07-24 22:45:24', '2025-07-24 22:46:01'),
(20, 'SV7. Nguyễn Văn G', 'sv7@gmail.com', NULL, '$2y$10$6p2y0Pr7JUVR91KVii5ohOIACW1FHysFNDToKuKll/OmeeLzdhwUK', 'avatar.png', NULL, '2025-07-24 22:46:58', '2025-07-24 22:46:58'),
(21, 'SV8. Nguyễn Văn H', 'sv8@gmail.com', NULL, '$2y$10$eWZgc3r494Pl71.xaWUu7.4RV2.fSbPSypIUo4RR4h9AKoSXtJGfO', 'avatar.png', NULL, '2025-07-24 22:48:07', '2025-07-24 22:48:07'),
(22, 'SV9. Nguyễn Văn K', 'sv9@gmail.com', NULL, '$2y$10$3p8gwRdHbiFzHLmIGcP3ceicXmMB8U7DnTPTpcDcG9AuqGDsvT3HG', 'avatar.png', NULL, '2025-07-24 22:48:53', '2025-07-24 22:48:53');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `diem`
--
ALTER TABLE `diem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `diem_teacher_id_foreign` (`teacher_id`),
  ADD KEY `diem_student_id_foreign` (`student_id`),
  ADD KEY `diem_subject_id_foreign` (`subject_id`);

--
-- Chỉ mục cho bảng `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `grade_subject`
--
ALTER TABLE `grade_subject`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Chỉ mục cho bảng `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Chỉ mục cho bảng `parents`
--
ALTER TABLE `parents`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Chỉ mục cho bảng `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Chỉ mục cho bảng `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `diem`
--
ALTER TABLE `diem`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `grades`
--
ALTER TABLE `grades`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `grade_subject`
--
ALTER TABLE `grade_subject`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `parents`
--
ALTER TABLE `parents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `diem`
--
ALTER TABLE `diem`
  ADD CONSTRAINT `diem_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `diem_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `diem_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
