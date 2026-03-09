-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Mar 09, 2026 at 01:17 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `php_second_project`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id_category` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id_category`, `name`) VALUES
(1, 'Хиты'),
(2, 'Наши букеты');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint UNSIGNED NOT NULL,
  `id_user` bigint UNSIGNED NOT NULL,
  `id_bouquet` bigint UNSIGNED NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grammer_answers`
--

CREATE TABLE `grammer_answers` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `liked_questions` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `questions` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `answers` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `answers_result` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `updated_at` datetime NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grammer_answers`
--

INSERT INTO `grammer_answers` (`id`, `user_id`, `liked_questions`, `questions`, `answers`, `answers_result`, `updated_at`, `created_at`) VALUES
(9, 2, '[]', '[5,3,1,4,2]', '[1,1,1,1,1]', '[1,0,1,0,1]', '2025-05-08 18:06:01', '2025-05-08 18:06:01'),
(10, 2, '[]', '[1,4,5,2,3]', '[1,1,1,1,1]', '[1,0,1,1,0]', '2025-05-08 18:11:03', '2025-05-08 18:11:03'),
(11, 2, '[]', '[5,4,2,1,3]', '[1,0,3,2,1]', '[1,1,0,0,0]', '2025-05-08 18:15:25', '2025-05-08 18:15:25'),
(12, 2, '[]', '[2,3,5,1,4]', '[1,1,0,3,2]', '[1,0,0,0,0]', '2025-05-08 18:20:28', '2025-05-08 18:20:28'),
(13, 2, '[]', '[1,5,2,3,4]', '[1,1,1,1,3]', '[1,1,1,0,0]', '2025-05-08 19:34:59', '2025-05-08 19:34:59'),
(14, 2, '[]', '[2,4,5,3,1]', '[1,1,1,1,1]', '[1,0,1,0,1]', '2025-05-14 18:35:19', '2025-05-14 18:35:19'),
(15, 2, '[3,1]', '[3,2,4,5,1]', '[1,1,1,1,1]', '[0,1,0,1,1]', '2025-05-15 08:30:05', '2025-05-15 08:30:05'),
(16, 2, '[3,1]', '[3,2,4,5,1]', '[1,1,1,1,1]', '[0,1,0,1,1]', '2025-05-15 08:36:04', '2025-05-15 08:36:04'),
(17, 2, '[2,5,1]', '[2,4,5,3,1]', '[1,1,1,0,1]', '[1,0,1,0,1]', '2025-05-15 08:49:05', '2025-05-15 08:49:05'),
(18, 2, '[3]', '[2,5,4,1,3]', '[0,1,2,0,2]', '[0,1,0,0,1]', '2025-05-15 10:59:04', '2025-05-15 10:59:04'),
(19, 2, '[10,8]', '[9,10,8,6,7]', '[1,1,3,1,3]', '[1,0,0,0,0]', '2025-05-15 11:01:07', '2025-05-15 11:01:07'),
(20, 2, '[5,1]', '[2,3,5,4,1]', '[0,1,2,2,0]', '[0,0,0,0,0]', '2025-05-15 11:14:50', '2025-05-15 11:14:50'),
(21, 2, '[4]', '[4,2,5,1,3]', '[1,1,2,2,2]', '[0,1,0,0,1]', '2025-05-18 20:57:42', '2025-05-18 20:57:42'),
(22, 2, '[]', '[2,4,3,5,1]', '[0,0,1,1,2]', '[0,1,0,1,0]', '2025-05-20 01:11:03', '2025-05-20 01:11:03'),
(23, 2, '[]', '[2,4,3,5,1]', '[0,0,1,1,1]', '[0,1,0,1,1]', '2025-05-20 01:11:06', '2025-05-20 01:11:06'),
(24, 2, '[2]', '[3,1,5,2,4]', '[2,1,1,1,1]', '[1,1,1,1,0]', '2025-05-24 17:46:59', '2025-05-24 17:46:59'),
(25, 2, '[4]', '[3,4,5,2,1]', '[0,2,1,1,1]', '[0,0,1,1,1]', '2025-05-28 08:35:41', '2025-05-28 08:35:41');

-- --------------------------------------------------------

--
-- Table structure for table `grammer_categories`
--

CREATE TABLE `grammer_categories` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grammer_categories`
--

INSERT INTO `grammer_categories` (`id`, `name`) VALUES
(1, 'Существительные'),
(2, 'Прилагательные'),
(3, 'Глаголы'),
(4, 'Местоимения'),
(5, 'Предлоги'),
(6, 'Числительные'),
(7, 'Наречия'),
(8, 'Союзы');

-- --------------------------------------------------------

--
-- Table structure for table `grammer_questions`
--

CREATE TABLE `grammer_questions` (
  `id` int NOT NULL,
  `question` text COLLATE utf8mb4_general_ci NOT NULL,
  `options` text COLLATE utf8mb4_general_ci NOT NULL,
  `correct_answer` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `category_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grammer_questions`
--

INSERT INTO `grammer_questions` (`id`, `question`, `options`, `correct_answer`, `category_id`) VALUES
(1, 'Выберите правильную форму существительного: \"У меня нет ___.\"', 'книга,книги,книгу,книгой', 'книги', 1),
(2, 'Что из перечисленного является одушевлённым существительным?', 'стол,кот,окно,камень', 'кот', 1),
(3, 'Какой род у слова \"море\"?', 'мужской,женский,средний,общий', 'средний', 1),
(4, 'Укажите верное склонение слова \"друг\" в родительном падеже.', 'друга,другу,другом,друге', 'друга', 1),
(5, 'Как изменится слово \"девочка\" в предложении: \"У ___ красивая игрушка.\"', 'девочка,девочки,девочку,девочкой', 'девочки', 1),
(6, 'Выберите правильную форму прилагательного: \"Он человек ___.\"', 'умный,умного,умному,умным', 'умный', 2),
(7, 'Какое из слов является прилагательным?', 'бежать,высокий,стол,быстро', 'высокий', 2),
(8, 'Согласуйте прилагательное с существительным: \"___ здание\"', 'красивый,красивая,красивое,красивому', 'красивое', 2),
(9, 'Что выражает прилагательное?', 'действие,признак предмета,число,связь', 'признак предмета', 2),
(10, 'Укажите форму сравнительной степени прилагательного \"добрый\".', 'добрее,добреее,более добрый,самый добрый', 'добрее', 2);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2014_10_12_100000_create_password_resets_table', 2),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 3),
(6, '2025_05_19_065059_create_categories_table', 3),
(7, '2025_05_19_065100_create_flowers_table', 3),
(8, '2025_05_19_065101_create_bouquets_table', 4),
(9, '2025_05_19_065102_create_bouquet_flower_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reading_answers`
--

CREATE TABLE `reading_answers` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `text_id` int NOT NULL,
  `reading_answers` text COLLATE utf8mb4_general_ci NOT NULL,
  `interactive_answers` text COLLATE utf8mb4_general_ci NOT NULL,
  `liked` tinyint(1) NOT NULL,
  `updated_at` datetime NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reading_answers`
--

INSERT INTO `reading_answers` (`id`, `user_id`, `text_id`, `reading_answers`, `interactive_answers`, `liked`, `updated_at`, `created_at`) VALUES
(18, 2, 1, '[{\"id\":1,\"selected\":\"1\",\"correct\":true},{\"id\":4,\"selected\":\"1\",\"correct\":true},{\"id\":2,\"selected\":null,\"correct\":false},{\"id\":3,\"selected\":null,\"correct\":false},{\"id\":5,\"selected\":null,\"correct\":false}]', '[{\"selected\":\"0\",\"correct\":true},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 1, '2025-05-14 20:53:19', '2025-05-14 20:53:19'),
(19, 2, 1, '[{\"id\":1,\"selected\":\"1\",\"correct\":true},{\"id\":4,\"selected\":\"1\",\"correct\":true},{\"id\":2,\"selected\":null,\"correct\":false},{\"id\":3,\"selected\":null,\"correct\":false},{\"id\":5,\"selected\":null,\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":\"0\",\"correct\":true},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-14 20:55:55', '2025-05-14 20:55:55'),
(20, 2, 1, '[{\"id\":1,\"selected\":\"1\",\"correct\":true},{\"id\":2,\"selected\":\"1\",\"correct\":false},{\"id\":3,\"selected\":null,\"correct\":false},{\"id\":4,\"selected\":null,\"correct\":false},{\"id\":5,\"selected\":null,\"correct\":false}]', '[{\"selected\":\"0\",\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":\"0\",\"correct\":false},{\"selected\":\"0\",\"correct\":true},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-18 16:21:15', '2025-05-18 16:21:15'),
(21, 2, 1, '[{\"id\":1,\"selected\":\"1\",\"correct\":true},{\"id\":2,\"selected\":null,\"correct\":false},{\"id\":3,\"selected\":null,\"correct\":false},{\"id\":4,\"selected\":null,\"correct\":false},{\"id\":5,\"selected\":null,\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":\"0\",\"correct\":true},{\"selected\":\"1\",\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-18 16:21:39', '2025-05-18 16:21:39'),
(22, 2, 1, '[{\"id\":1,\"selected\":null,\"correct\":false},{\"id\":2,\"selected\":null,\"correct\":false},{\"id\":3,\"selected\":null,\"correct\":false},{\"id\":4,\"selected\":null,\"correct\":false},{\"id\":5,\"selected\":null,\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 1, '2025-05-18 20:47:19', '2025-05-18 20:47:19'),
(23, 2, 1, '[{\"id\":1,\"selected\":null,\"correct\":false},{\"id\":2,\"selected\":null,\"correct\":false},{\"id\":3,\"selected\":null,\"correct\":false},{\"id\":4,\"selected\":null,\"correct\":false},{\"id\":5,\"selected\":null,\"correct\":false}]', '[{\"selected\":\"0\",\"correct\":false},{\"selected\":\"0\",\"correct\":true},{\"selected\":\"1\",\"correct\":false},{\"selected\":\"1\",\"correct\":false},{\"selected\":\"1\",\"correct\":false},{\"selected\":\"2\",\"correct\":false}]', 0, '2025-05-18 21:00:15', '2025-05-18 21:00:15'),
(24, 2, 1, '[{\"id\":1,\"selected\":\"0\",\"correct\":false},{\"id\":2,\"selected\":\"0\",\"correct\":false},{\"id\":3,\"selected\":\"1\",\"correct\":false},{\"id\":4,\"selected\":\"2\",\"correct\":false},{\"id\":5,\"selected\":\"2\",\"correct\":true}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-18 21:00:26', '2025-05-18 21:00:26'),
(25, 2, 3, '[{\"id\":11,\"selected\":null,\"correct\":false}]', '[{\"selected\":\"1\",\"correct\":true},{\"selected\":\"1\",\"correct\":false},{\"selected\":\"0\",\"correct\":true},{\"selected\":\"0\",\"correct\":false},{\"selected\":\"1\",\"correct\":true}]', 0, '2025-05-19 05:46:14', '2025-05-19 05:46:14'),
(26, 2, 3, '[{\"id\":11,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 1, '2025-05-19 05:47:16', '2025-05-19 05:47:16'),
(27, 2, 3, '[{\"id\":11,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-19 06:41:47', '2025-05-19 06:41:47'),
(28, 2, 2, '[{\"id\":6,\"selected\":\"0\",\"correct\":true},{\"id\":7,\"selected\":\"0\",\"correct\":false},{\"id\":8,\"selected\":\"0\",\"correct\":false},{\"id\":9,\"selected\":\"2\",\"correct\":false},{\"id\":12,\"selected\":\"1\",\"correct\":true},{\"id\":14,\"selected\":\"2\",\"correct\":false},{\"id\":16,\"selected\":\"2\",\"correct\":false},{\"id\":18,\"selected\":\"2\",\"correct\":false},{\"id\":20,\"selected\":\"1\",\"correct\":true},{\"id\":21,\"selected\":\"3\",\"correct\":false},{\"id\":22,\"selected\":\"0\",\"correct\":false},{\"id\":10,\"selected\":null,\"correct\":false},{\"id\":13,\"selected\":null,\"correct\":false},{\"id\":15,\"selected\":null,\"correct\":false},{\"id\":17,\"selected\":null,\"correct\":false},{\"id\":19,\"selected\":null,\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-19 06:43:08', '2025-05-19 06:43:08'),
(29, 2, 1, '[{\"id\":1,\"selected\":\"0\",\"correct\":false},{\"id\":2,\"selected\":\"0\",\"correct\":false},{\"id\":3,\"selected\":\"0\",\"correct\":true},{\"id\":4,\"selected\":\"0\",\"correct\":false},{\"id\":5,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-19 06:43:33', '2025-05-19 06:43:33'),
(30, 2, 3, '[{\"id\":11,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-19 07:05:23', '2025-05-19 07:05:23'),
(31, 2, 3, '[{\"id\":11,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-19 07:07:18', '2025-05-19 07:07:18'),
(32, 2, 3, '[{\"id\":11,\"selected\":\"2\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-19 07:07:48', '2025-05-19 07:07:48'),
(33, 2, 3, '[{\"id\":11,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-19 07:15:11', '2025-05-19 07:15:11'),
(34, 2, 3, '[{\"id\":11,\"selected\":null,\"correct\":false}]', '[{\"selected\":\"0\",\"correct\":false},{\"selected\":\"2\",\"correct\":true},{\"selected\":\"1\",\"correct\":false},{\"selected\":\"1\",\"correct\":true},{\"selected\":\"1\",\"correct\":true}]', 0, '2025-05-19 07:17:06', '2025-05-19 07:17:06'),
(35, 2, 3, '[{\"id\":11,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-20 08:18:18', '2025-05-20 08:18:18'),
(36, 2, 3, '[{\"id\":11,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-20 08:18:34', '2025-05-20 08:18:34'),
(37, 2, 3, '[{\"id\":11,\"selected\":null,\"correct\":false}]', '[{\"selected\":\"0\",\"correct\":false},{\"selected\":\"1\",\"correct\":false},{\"selected\":\"0\",\"correct\":true},{\"selected\":\"0\",\"correct\":false},{\"selected\":\"0\",\"correct\":false}]', 0, '2025-05-20 08:19:42', '2025-05-20 08:19:42'),
(38, 2, 1, '[{\"id\":1,\"selected\":\"0\",\"correct\":false},{\"id\":2,\"selected\":\"2\",\"correct\":true},{\"id\":3,\"selected\":\"2\",\"correct\":false},{\"id\":4,\"selected\":\"1\",\"correct\":true},{\"id\":5,\"selected\":\"2\",\"correct\":true}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-05-24 17:47:58', '2025-05-24 17:47:58'),
(39, 2, 1, '[{\"id\":1,\"selected\":null,\"correct\":false},{\"id\":2,\"selected\":null,\"correct\":false},{\"id\":3,\"selected\":null,\"correct\":false},{\"id\":4,\"selected\":null,\"correct\":false},{\"id\":5,\"selected\":null,\"correct\":false}]', '[{\"selected\":\"0\",\"correct\":false},{\"selected\":\"1\",\"correct\":false},{\"selected\":\"0\",\"correct\":false},{\"selected\":\"2\",\"correct\":false},{\"selected\":\"0\",\"correct\":false},{\"selected\":\"2\",\"correct\":false}]', 0, '2025-05-24 17:48:44', '2025-05-24 17:48:44'),
(40, 2, 1, '[{\"id\":1,\"selected\":null,\"correct\":false},{\"id\":2,\"selected\":null,\"correct\":false},{\"id\":3,\"selected\":null,\"correct\":false},{\"id\":4,\"selected\":null,\"correct\":false},{\"id\":5,\"selected\":null,\"correct\":false}]', '[{\"selected\":\"1\",\"correct\":true},{\"selected\":\"0\",\"correct\":true},{\"selected\":\"1\",\"correct\":false},{\"selected\":\"2\",\"correct\":false},{\"selected\":\"0\",\"correct\":false},{\"selected\":\"0\",\"correct\":true}]', 0, '2025-05-28 08:36:54', '2025-05-28 08:36:54'),
(41, 3, 3, '[{\"id\":11,\"selected\":\"0\",\"correct\":false}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 1, '2025-09-10 10:56:59', '2025-09-10 10:56:59'),
(42, 3, 1, '[{\"id\":1,\"selected\":\"1\",\"correct\":true},{\"id\":2,\"selected\":\"1\",\"correct\":false},{\"id\":3,\"selected\":\"0\",\"correct\":true},{\"id\":4,\"selected\":\"1\",\"correct\":true},{\"id\":5,\"selected\":\"2\",\"correct\":true}]', '[{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false},{\"selected\":null,\"correct\":false}]', 0, '2025-09-10 10:59:06', '2025-09-10 10:59:06');

-- --------------------------------------------------------

--
-- Table structure for table `reading_interactives`
--

CREATE TABLE `reading_interactives` (
  `id` int NOT NULL,
  `passage` text COLLATE utf8mb4_general_ci NOT NULL,
  `correct_answers` text COLLATE utf8mb4_general_ci NOT NULL,
  `options` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `text_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reading_interactives`
--

INSERT INTO `reading_interactives` (`id`, `passage`, `correct_answers`, `options`, `text_id`) VALUES
(1, 'В деревне Простоквашино живёт необычная ----- семья. Здесь вместе живут мальчик, кот и собака. Кот Матроскин очень ----- и любит порядок, а Шарик — добрый и ----- друг. Однажды друзья решили построить новый ----- для своих приключений. Для этого им понадобились инструменты и ----- . Дядя Фёдор всегда придумывает интересные ----- для своих друзей.', 'необычная,умный,верный,дом,материалы,истории', '[[\"большая\", \"необычная\", \"шумная\"],[\"умный\", \"ленивый\", \"злой\"],[\"глупый\", \"вредный\", \"верный\"],[\"дом\", \"магазин\", \"велосипед\"],[\"игрушки\", \"продукты\", \"материалы\"],[\"истории\", \"книги\", \"вопросы\"]]', 1),
(2, 'Part 1,Part 2,Part 3,Part 4,Part 5', 'apple,red,banana,yellow,green', '[[\"apple\", \"orange\", \"banana\"], [\"red\", \"blue\", \"green\"], [\"banana\", \"grape\", \"apple\"], [\"yellow\", \"purple\", \"red\"], [\"green\", \"blue\", \"yellow\"]]', 2),
(3, 'Солдат после долгой службы возвращался домой. Он устал и хотел есть. В деревне он постучался в дом и попросил отдохнуть. Старуха пустила его, но сказала, что у неё нет -----. Однако в доме пахло пирогами. Тогда солдат предложил сварить кашу из -----. Он попросил котёл, налил в него воды и положил туда топор. Когда вода закипела, он сказал, что жаль, что нет -----, и старуха её принесла. Потом он добавил, что неплохо было бы положить немного масла. Старуха принесла и масло. Каша получилась вкусной. В конце старуха спросила, когда они будут есть топор, а солдат ответил, что он ещё не -----. Он положил его в рюкзак и ушёл. Так солдат получил вкусный ----- благодаря своей хитрости.', 'еды,топор,крупы,он не сварился,кашу', '[[\"денег\", \"еды\", \" времени\"], [\"камень\", \"нож\", \"топор\"], [\"крупы\", \"хлеба\", \"лука\"], [\"он потерян\", \"он не сварился\", \"он вкусный\"], [\"наказание\", \"кашу\", \"отдых\"]]', 3);

-- --------------------------------------------------------

--
-- Table structure for table `reading_options`
--

CREATE TABLE `reading_options` (
  `id` int NOT NULL,
  `items` text COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reading_questions`
--

CREATE TABLE `reading_questions` (
  `id` int NOT NULL,
  `text` text COLLATE utf8mb4_general_ci NOT NULL,
  `options` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `correct_answer` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `text_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reading_questions`
--

INSERT INTO `reading_questions` (`id`, `text`, `options`, `correct_answer`, `text_id`) VALUES
(1, 'Кто был главным героем книги «Дядя Фёдор, пёс и кот»?', 'Крокодил Гена,Дядя Фёдор,Чебурашка', 'Дядя Фёдор', 1),
(2, 'Почему родители называли своего сына Дядей Фёдором?', 'Потому что он был старше всех,Потому что он был очень умным и серьёзным,Потому что он любил животных', 'Потому что он любил животных', 1),
(3, 'Кто такие Матроскин и Шарик?', 'Друзья Дяди Фёдора — кот и собака,Родители Дяди Фёдора,Соседи по деревне', 'Друзья Дяди Фёдора — кот и собака', 1),
(4, 'Почему Дядя Фёдор ушёл из дома?', 'Потому что хотел поехать в Японию,Потому что мама не разрешила взять кота Матроскина домой,Потому что он не любил родителей', 'Потому что мама не разрешила взять кота Матроскина домой', 1),
(5, 'Чему учился Эдуард Успенский по профессии?', 'Библиотекарь,Писатель,Инженер', 'Инженер', 1),
(6, 'Question 2.1', 'Option A,Option B,Option C', 'Option A', 2),
(7, 'Question 2.2', 'Option A,Option B,Option C', 'Option B', 2),
(8, 'Question 2.3', 'Option A,Option B,Option C', 'Option C', 2),
(9, 'Question 2.4', 'Option A,Option B,Option C', 'Option A', 2),
(10, 'Question 2.5', 'Option A,Option B,Option C', 'Option B', 2),
(11, 'Почему солдат постучался в дом старухи?\r\n', 'Он хотел переночевать.,Он устал и хотел поесть.,Он искал свою семью.', 'Он устал и хотел поесть.', 3),
(12, 'Кто был Мороз Иванович?', 'Лесной разбойник,Хозяин зимы и холода,Старик, потерявшийся в лесу,Волшебник из жарких стран', 'Хозяин зимы и холода', 2),
(13, 'Кто был Мороз Иванович?', 'Лесной разбойник,Хозяин зимы и холода,Старик, потерявшийся в лесу,Волшебник из жарких стран', 'Хозяин зимы и холода', 2),
(14, 'Что случилось с напёрстком у Рукодельницы?', 'Он упал в колодец,Его украла Ленивица,Он растаял,Он сломался', 'Он упал в колодец', 2),
(15, 'Почему Рукодельница прыгнула в колодец?', 'Искупаться,Найти напёрсток,Сбежать из дома,Увидеть Мороза Ивановича', 'Найти напёрсток', 2),
(16, 'Чем занималась Рукодельница в доме Мороза Ивановича?', 'Ничем,Работала: шила, убирала, готовила,Учила его грамоте,Колола дрова', 'Работала: шила, убирала, готовила', 2),
(17, 'Что дал Мороз Иванович Рукодельнице на прощание?', 'Пирожок,Книгу,Сундук с подарками,Напёрсток изо льда', 'Сундук с подарками', 2),
(18, 'Почему Ленивица решила тоже попасть к Морозу Ивановичу?', 'Потому что ей было скучно,Чтобы получить подарки, не работая,Она хотела вернуть Рукодельницу,Чтобы наказать Мороза Ивановича', 'Чтобы получить подарки, не работая', 2),
(19, 'Как вела себя Ленивица у Мороза Ивановича?', 'Работала лучше Рукодельницы,Пела и плясала,Ленилась и ничего не делала,Убирала и стирала', 'Ленилась и ничего не делала', 2),
(20, 'Чем наградил Мороз Иванович Ленивицу?', 'Тем же сундуком,Грязным корытом,Золотыми ложками,Кольцом изо льда', 'Грязным корытом', 2),
(21, 'Какой главный урок в сказке?', 'Всегда прыгай в колодец,Не стоит лениться только у Мороза,Трудолюбие вознаграждается, лень — наказывается,Надо быть хитрым', 'Трудолюбие вознаграждается, лень — наказывается', 2),
(22, 'Какой жанр у сказки «Мороз Иванович»?', 'Быль,Литературная сказка,Народная сказка,Басня', 'Литературная сказка', 2);

-- --------------------------------------------------------

--
-- Table structure for table `reading_texts`
--

CREATE TABLE `reading_texts` (
  `id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `text` text COLLATE utf8mb4_general_ci NOT NULL,
  `audio` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `translate` text COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `level` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reading_texts`
--

INSERT INTO `reading_texts` (`id`, `title`, `text`, `audio`, `translate`, `image`, `level`) VALUES
(1, 'ВЕСЁЛЫЙ ПИСАТЕЛЬ', 'Эдуáрд Успéнский – замечáтельный росси́йский дéтский писáтель. Сáмые популя́рные геро́и его́ книг— до́брый Крокоди́л Ге́на, Чебура́шка, кот Матро́скин и Дя́дя Фёдор.\r\nКни́га Успе́нского «Дя́дя Фёдор, пёс и кот» вы́шла в 1974 году́. Гла́вным геро́ем кни́ги был шестиле́тний ма́льчик, кото́рого зва́ли Дя́дей Фёдором. Обы́чно сло́во «дя́дя» испо́льзуют ма́ленькие де́ти, когда́ разгова́ривают со взро́слыми мужчи́нами. Ма́ма и па́па называ́ли своего́ сы́на дя́дей Фёдором, потому́ что он был о́чень у́мным и серьёзным.Одна́жды Дя́дя Фёдор нашёл кота́, кото́рого зва́ли Матро́скин. Кста́ти, кот прекра́сно говори́л по-ру́сски. Дя́дя Фёдор хоте́л взять его́ домо́й, но ма́ма не разреши́ла. Тогда́ Дя́дя Фёдор ушёл из до́ма. Вме́сте с Матро́скиным и соба́кой Ша́риком они́ реши́ли жить в ста́ром пусто́м до́ме в дере́вне Простоква́шино.По мно́гим кни́гам Успе́нского сня́ли мультфи́льмы, и мультфи́льмы э́ти о́чень популя́рны не то́лько в Росси́и. Наприме́р, Чебура́шку о́чень лю́бят в Япо́нии.\r\n\r\nИнтере́сно, что Эдуа́рд Успе́нский никогда́ не учи́лся писа́ть кни́ги: он по профе́ссии инжене́р и образова́ние получи́л в авиацио́нном институ́те.', '1.ogg', 'ادوارد اوسپنسکی نویسنده‌ی فوق‌العاده‌ی کودک و نوجوان اهل روسیه است. محبوب‌ترین شخصیت‌های کتاب‌های او تمساح مهربان گنا، چبوراشکا، گربه ماتروسکین و عمو فئودور هستند.\r\nکتاب «عمو فئودور، سگ و گربه» اثر اوسپنسکی در سال ۱۹۷۴ منتشر شد. شخصیت اصلی کتاب پسری شش ساله به نام عمو فئودور بود. معمولاً کلمه «عمو» را بچه‌های کوچک هنگام صحبت با مردان بالغ به کار می‌برند. مامان و بابا پسرشان را عمو فئودور صدا می‌زدند چون خیلی باهوش و جدی بود. روزی عمو فئودور گربه‌ای پیدا کرد که نامش ماتروسکین بود. به هر حال، گربه کاملاً روسی صحبت می‌کرد. عمو فئودور می‌خواست او را به خانه ببرد، اما مادرش اجازه نداد. سپس عمو فئودور خانه را ترک کرد. آنها به همراه ماتروسکین و سگ شاریک تصمیم گرفتند در یک خانه خالی قدیمی در روستای پروستوواشینو زندگی کنند. بسیاری از کتاب‌های اوسپنسکی به صورت کارتون ساخته شده‌اند و این کارتون‌ها نه تنها در روسیه بسیار محبوب هستند. به عنوان مثال، چبوراشکا در ژاپن بسیار محبوب است.\r\n\r\nجالب است که ادوارد اوسپنسکی هرگز نوشتن کتاب را یاد نگرفت: او به طور حرفه ای مهندس است و تحصیلات خود را در یک موسسه هوانوردی دریافت کرده است.', '1.png', 'A1'),
(2, 'Мороз Иванович', 'В одно́м до́ме жи́ли две де́вочки – Рукоде́льница и Лени́вица. Рукоде́льница была́ у́мная де́вочка. Ра́но встава́ла, сама́ одева́лась и ра́зными дела́ми занима́лась. Пекла́ хлеб, убира́ла в до́ме, корми́ла петуха́ и ходи́ла к коло́дцу за водо́й.\r\nА Лени́вица всё вре́мя в крова́ти лежа́ла. Когда́ не хоте́ла лежа́ть, проси́ла Рукоде́льницу: «Наде́нь мне чуло́чки, наде́нь мне ту́фельки». Пото́м спра́шивала: «Нет ли бу́лочки?».\r\nА Рукоде́льница всё вре́мя де́лом была́ занята́. Во́ду приноси́ла, в кувши́ны налива́ла, пото́м сади́лась чулки́ вяза́ть или платки́ и руба́шки ши́ть. И ещё пе́сенку напева́ла. Никогда́ не скуча́ла.\r\nОдна́жды с Рукоде́льницей беда́ случи́лась. Пошла́ она́ на коло́дец за водо́й. Опусти́ла ведро́ на верёвке, а верёвка оборвала́сь. Упа́ло ведро́ в коло́дец.\r\nРаспла́калась бе́дная Рукоде́льница, рассказа́ла Лени́вице про своё несча́стье.\r\nА Лени́вица ей отве́тила:\r\n– Сама́ ведёрко утопи́ла, сама́ и достава́й.\r\nПошла́ бе́дная Рукоде́льница опя́ть к коло́дцу и спусти́лась по верёвке на дно. Тут с ней чу́до случи́лось. То́лько спусти́лась, ви́дит – перед ней пе́чка, а в пе́чке – румя́ный пирожо́к:\r\n– Я совсе́м гото́в! Кто меня́ из пе́чки возьмёт, тот со мной и пойдёт!\r\nРукоде́льница бы́стро схвати́ла лопа́тку, доста́ла пирожо́к и положи́ла его́ в карма́н. Пошла́ она́ да́льше.\r\nВи́дит – сад, в саду́ – я́блоня, а на я́блоне – я́блочки.\r\n– Мы я́блочки зре́лые, вку́сные. Кто нас с де́рева сорвёт, тот себе́ и возьмёт.\r\nРукоде́льница подошла́ к де́реву, потрясла́ ве́тки. Золоты́е я́блочки так и посы́пались.\r\nПошла́ она́ да́льше. Ви́дит – на ледяно́й ла́вочке сиди́т седо́й стари́к, Моро́з Ива́нович.\r\n– А! – сказа́л он. – Здра́вствуй, краса́вица!\r\nПосади́л он Рукоде́льницу о́коло себя́. Они́ вме́сте поза́втракали пирожко́м и сла́дкими я́блочками.\r\nСказа́л Моро́з Ива́нович: – Спаси́бо, что ты мне пирожо́к принесла́. Давно́ я ничего́ горя́чего не ел. Зна́ю я, заче́м ты пришла́. Твоё ведёрко в мой коло́дец упа́ло. Я отда́м тебе́ ведёрко, е́сли порабо́таешь у меня́ три дня. Снача́ла пойди́ в дом и пригото́вь мне мя́гкую посте́ль.\r\nДом у Моро́за Ива́новича был весь ледяно́й. И две́ри, и око́шки, и пол – ледяны́е. На сте́нах – сне́жные звёздочки. Со́лнышко на них свети́ло, и всё в до́ме блесте́ло. На посте́ли у Моро́за Ива́новича вме́сто пери́ны лежа́л снег.\r\nСта́ла Рукоде́льница его́ взбива́ть, что́бы старику́ бы́ло мя́гко спать. Ру́ки у неё замёрзли, па́льчики побеле́ли. Сказа́л Моро́з Ива́нович:\r\n– А ты сне́гом па́льцы потри́, они́ и согре́ются.\r\nМоро́з Ива́нович поблагодари́л Рукоде́льницу и лёг спать на свою́ сне́жную посте́ль.А Рукоде́льница всё в до́ме убрала́, еду́ пригото́вила, оде́жду старику́ заши́ла.\r\nКогда́ Моро́з просну́лся, он был всем о́чень дово́лен.\r\nРукоде́льница спроси́ла:\r\n– Моро́з Ива́нович, заче́м ты в коло́дце сиди́шь?\r\nОтве́тил Моро́з Ива́нович:\r\n– Весна́ подхо́дит, мне жа́рко стано́вится. А в коло́дце и ле́том хо́лодно. Поэ́тому вода́ здесь холо́дная да́же в са́мую жару́.\r\nСпроси́ла Рукоде́льница:\r\n– А заче́м ты, Моро́з Ива́нович, зимо́й по у́лицам хо́дишь и в око́шки стучи́шь?\r\nОтвеча́л Моро́з Ива́нович:\r\n– Что́бы лю́ди не забыва́ли пе́чи топи́ть и дома́ согрева́ть. А ещё стучу́, чтоб никто́ не забыва́л бе́дным помога́ть. Ведь у ни́х ни шу́бы, ни дро́в нет.Прожила́ Рукоде́льница у Моро́за Ива́новича це́лых три дня. На тре́тий день он сказа́л ей:\r\n– Спаси́бо тебе́! У́мная ты де́вочка. Пора́довала ты меня́, старика́. За э́то я тебя́ отблагодарю́.\r\nНасы́пал Моро́з Ива́нович Рукоде́льнице по́лное ведёрко сере́бряных моне́т. И ещё подари́л на па́мять бриллиа́нтик – плато́чек зака́лывать. Рукоде́льница поблагодари́ла старика́. Приколо́ла бриллиа́нтик, взяла́ ведёрко, пошла́ опя́ть к коло́дцу. И подняла́сь по верёвке наве́рх.\r\nПодошла́ она́ к до́му. Пету́х уви́дел её, обра́довался, взлете́л на забо́р и закрича́л:\r\n– Кукареку́-кукареки́! У Рукоде́льницы в ведёрке моне́ты!\r\nРукоде́льница пришла́ домо́й и рассказа́ла Лени́вице, что с ней случи́лось. Лени́вица то́же захоте́ла пода́рок от Моро́за получи́ть.\r\nПошла́ она́ к коло́дцу и спусти́лась по верёвке вниз. Смо́трит – пе́ред не́й пе́чка, а в пе́чке – румя́ный пирожо́к:\r\n– Я совсе́м гото́в! Кто меня́ из пе́чки возьмёт, тот со мной и пойдёт!\r\nА Лени́вица ему́ отвеча́ла:\r\n– Не буду́ я лопа́тку поднима́ть и тебя́ из пе́чки достава́ть.\r\nИ пошла́ да́льше. Ви́дит – сад. В саду́ – я́блоня, а на ней – я́блочки.\r\n– Мы я́блочки зре́лые, вку́сные. Кто нас с де́рева сорвёт, тот себе́ и возьмёт.\r\nА Лени́вица им отве́тила:\r\n– Не бу́ду я ру́ки поднима́ть и ве́тки трясти́…\r\nИ пошла́ она́ да́льше.\r\nВи́дит – сиди́т на ледяно́й скаме́ечке Моро́з Ива́нович. Спра́шивает он её:\r\n– Что тебе́ ну́жно, де́вочка?\r\nОтвеча́ет Лени́вица:\r\n– Пришла́ я к тебе́ порабо́тать и за рабо́ту пода́рок получи́ть.\r\nГовори́т стари́к:\r\n– Хорошо́, де́вочка. Кака́я бу́дет твоя́ рабо́та, тако́й и пода́рок полу́чишь.– Снача́ла пойди́ в дом и пригото́вь мне посте́ль, пото́м свари́ еду́, оде́жду мою́ заше́й.\r\nПоду́мала Лени́вица: «Не бу́ду я посте́ль гото́вить! Стари́к и на тако́й уснёт».\r\nМоро́з лёг в посте́ль и засну́л. Бу́дто ничего́ не заме́тил.\r\nЛени́вица пришла́ на ку́хню и не зна́ла, что ей де́лать. Ку́шать она́ люби́ла, а еду́ никогда́ не гото́вила. Она́ посмотре́ла вокру́г. Лежа́ли тут: зе́лень, мя́со, ры́ба, горчи́ца и квас. Поду́мала она́, всё ко́е-как почи́стила, поре́зала и в кастрю́лю положи́ла.\r\nСтари́к просну́лся, про́сит обе́дать. Лени́вица принесла́ ему́ всю кастрю́лю и да́же ска́терть не постели́ла. Моро́з Ива́нович попро́бовал, ничего́ не сказа́л, но есть не стал, сам обе́д пригото́вил. Лени́вица с ним пое́ла, да́же па́льчики облиза́ла – так вку́сно было́. Пото́м Моро́з опя́ть лёг отдохну́ть, а Лени́вице напо́мнил про други́е дела́.\r\n– Посмо́трим, кака́я твоя́ друга́я рабо́та бу́дет.Хоте́ла Лени́вица оде́жду Моро́за заши́ть. А как э́то де́лают – не зна́ла. Так всё и оста́вила. Стари́к опя́ть ничего́ не сказа́л.\r\nОни́ поу́жинали, и Моро́з её спать уложи́л.\r\nА Лени́вица поду́мала: «Стари́к до́брый, он мне и так сере́бряных моне́т пода́рит».\r\nНа тре́тий день пришла́ Лени́вица к Моро́зу Ива́новичу и попроси́ла её домо́й отпусти́ть. И ещё моне́тки с бриллиа́нтиком за рабо́ту подари́ть.\r\nОтвеча́ет ей стари́к:\r\n– Хорошо́, кака́я была́ твоя́ рабо́та, тако́й и пода́рок полу́чишь.\r\nИ дал Моро́з Ива́нович Лени́вице о́чень большо́й кусо́к серебра́ и огро́мный бриллиа́нт. Де́вочка о́чень обра́довалась. Взяла́ пода́рки и домо́й побежа́ла, а «спаси́бо» сказа́ть забы́ла.\r\nВерну́лась домо́й и хва́стается:\r\n– Смотри́, Рукоде́льница, что я получи́ла! Мои́ пода́рки лу́чше!\r\nНе успе́ла она́ договори́ть, как кусо́к серебра́ раста́ял. В э́то вре́мя на́чал та́ять и бриллиа́нт. А пету́х взлете́л на забо́р и гро́мко закрича́л:\r\n– Кукареку́-кукуреку́лька! У Лени́вицы в рука́х ледяна́я сосу́лька!\r\n\r\n\r\n\r\n\r\n\r\n', '2.ogg', 'در یک خانه دو دختر زندگی می‌کردند - زن سوزن‌دوز و دختر تنبل. سوزن‌زن دختر باهوشی بود. او صبح زود از خواب بیدار می‌شد، لباس‌هایش را می‌پوشید و کارهای مختلف را انجام می‌داد. او نان پخت، خانه را تمیز کرد، به خروس غذا داد و برای آب به چاه رفت.\r\nو لیزیبونز تمام مدت در رختخواب دراز کشیده بود. وقتی نمی‌خواست دراز بکشد، از سوزن‌زن پرسید: «جوراب‌هایم را بپوش، کفش‌هایم را بپوش.» سپس پرسید: «نان هست؟»\r\nو زن سوزن‌زن تمام مدت مشغول کار خود بود. آب آورد، آن را در کوزه‌ها ریخت، سپس نشست و جوراب بافتنی یا شال و پیراهن دوخت. و او همچنین یک آهنگ خواند. هیچ‌وقت حوصله‌اش سر نمی‌رفت.\r\nروزی، برای زن سوزن‌دوز مشکلی پیش آمد. او به سمت چاه رفت تا کمی آب بیاورد. او سطل را با طناب پایین آورد، اما طناب پاره شد. سطل به چاه افتاد.\r\nسوزن‌دوز بیچاره زد زیر گریه و از بدبختی‌اش برای زن تنبل تعریف کرد.\r\nو تنبل به او پاسخ داد:\r\n- خودت سطل رو غرق کردی، خودت هم بیاریش بیرون.\r\nسوزن‌بان بیچاره به چاه برگشت و از طناب به ته چاه پایین آمد. سپس معجزه‌ای برای او اتفاق افتاد. به محض اینکه پایین آمد، اجاقی را در مقابل خود دید و در اجاق یک پای گلگون بود:\r\n- من کاملاً آماده‌ام! هر که مرا از تنور بردارد، با من خواهد رفت!\r\nاین صنعتگر به سرعت کفگیر را گرفت، پای را بیرون آورد و در جیبش گذاشت. او فراتر رفت.\r\nاو باغی را می‌بیند، در باغ یک درخت سیب وجود دارد و روی درخت سیب، سیب‌هایی هستند.\r\n- ما سیب‌های رسیده و خوشمزه‌ای هستیم. هر که ما را از درخت بچیند، ما را برای خود خواهد برد.\r\nسوزن‌زن به درخت نزدیک شد و شاخه‌ها را تکان داد. سیب‌های طلایی همینطور داشتند می‌افتادند.\r\nاو فراتر رفت. او پیرمردی خاکستری مو به نام موروز ایوانوویچ را می‌بیند که روی نیمکتی یخی نشسته است.\r\n- الف! - او گفت. - سلام، خوشگله!\r\nاو سوزن‌دوز را کنار خود نشاند. آنها با هم صبحانه خوردند، یک پای و سیب شیرین.\r\nموروز ایوانوویچ گفت: «ممنون که برای من پای آوردی.» خیلی وقته چیز گرم نخوردم. من که می‌دانم برای چه آمده‌ای. دلو تو چاه من افتاد. اگر سه روز برای من کار کنی، سطل را به تو می‌دهم. اول برو داخل خانه و برایم رختخواب نرمی آماده کن.\r\nخانه موروز ایوانوویچ کاملاً پوشیده از یخ بود. درها، پنجره‌ها و کف زمین یخ زده است. روی دیوارها ستاره‌های برفی وجود دارد. خورشید بر آنها می‌تابید و همه چیز در خانه برق می‌زد. به جای تخت پر، موروز ایوانوویچ روی تختش برف داشت.\r\nسوزن‌زن شروع به زدن آن کرد تا پیرمرد بتواند آرام بخوابد. دست‌هایش یخ زده بود و انگشتانش سفید شده بودند. موروز ایوانوویچ گفت:\r\n- انگشتانت را با برف مالش بده، گرم می‌شوند.\r\nموروز ایوانوویچ از سوزن‌دوز تشکر کرد و روی تخت برفی‌اش به رختخواب رفت. و سوزن‌زن همه چیز را در خانه تمیز کرد، غذا درست کرد و برای پیرمرد لباس دوخت.\r\nوقتی فراست از خواب بیدار شد، از همه چیز بسیار خوشحال بود.\r\nسوزن دوز پرسید:\r\n- موروز ایوانوویچ، چرا توی چاه نشسته‌ای؟\r\nموروز ایوانوویچ پاسخ داد:\r\nبهار داره میاد، من دارم گرمم میشه. و حتی در تابستان هم داخل چاه سرد است. به همین دلیل است که آب اینجا حتی در گرمترین هوا هم سرد است.\r\nسوزن دوز پرسید:\r\n- و چرا تو، موروز ایوانوویچ، زمستان‌ها در خیابان‌ها قدم می‌زنی و به پنجره‌ها می‌کوبی؟\r\nموروز ایوانوویچ پاسخ داد:\r\n– تا مردم فراموش نکنند اجاق‌هایشان را روشن کنند و خانه‌هایشان را گرم کنند. و من هم در می‌زنم تا کسی فراموش نکند که به فقرا کمک کند. از این گذشته، آنها نه کت خز داشتند و نه هیزم. سوزن‌زن سه روز تمام با موروز ایوانوویچ زندگی کرد. روز سوم به او گفت:\r\n- ممنون! تو دختر باهوشی هستی. پیرمرد، خوشحالم کردی. از این بابت از شما تشکر خواهم کرد.\r\nموروز ایوانوویچ یک سطل پر از سکه‌های نقره برای سوزن‌دوز ریخت. و او همچنین یک الماس به عنوان یادگاری به من داد - تا روسری را با سنجاق به آن وصل کنم. سوزن‌زن از پیرمرد تشکر کرد. او الماس را گرفت، سطل را برداشت و به چاه برگشت. و از طناب بالا رفت.\r\nبه خانه نزدیک شد. خروس او را دید، خوشحال شد، به بالای نرده پرواز کرد و بانگ زد:\r\n- خروس-ا-دودل-دو! زن صنعتگر سکه‌هایی در سطلش دارد!\r\nزن سوزن‌دوز به خانه آمد و آنچه را که برایش اتفاق افتاده بود برای زن تنبل تعریف کرد. تنبل همچنین می‌خواست از بابانوئل هدیه‌ای دریافت کند.\r\nاو به سمت چاه رفت و از طناب پایین آمد. او نگاه می‌کند - جلویش یک فر است و در فر یک پای گلگون وجود دارد:\r\n- من کاملاً آماده‌ام! هر که مرا از تنور بردارد، با من خواهد رفت!\r\nو زن تنبل به او پاسخ داد:\r\n– من بیل را برنمی‌دارم و تو را از تنور بیرون نمی‌آورم.\r\nو او فراتر رفت. او باغی می‌بیند. یک درخت سیب در باغ وجود دارد و روی آن سیب‌هایی هست.\r\n- ما سیب‌های رسیده و خوشمزه‌ای هستیم. هر که ما را از درخت بچیند، ما را برای خود خواهد برد.\r\nو تنبل به آنها پاسخ داد:\r\n– من دست‌هایم را بالا نمی‌برم و شاخه‌هایم را تکان نمی‌دهم...\r\nو او فراتر رفت.\r\nاو موروز ایوانوویچ را می‌بیند که روی نیمکتی یخی نشسته است. از او می‌پرسد:\r\n- دختر، چی لازم داری؟\r\nتنبل پاسخ می‌دهد:\r\n- من پیش شما آمدم تا کار کنم و برای کارم هدیه بگیرم.\r\nپیرمرد می‌گوید:\r\n- باشه دخترم. هر کاری که انجام می‌دهید، چنین هدیه‌ای دریافت خواهید کرد. - اول برو توی خانه و رختخوابم را آماده کن، بعد غذا بپز، لباس‌هایم را بدوز.\r\nزن تنبل با خودش فکر کرد: «من تخت را آماده نمی‌کنم! پیرمرد حتی روی این تخت هم خوابش می‌برد.»\r\nفراست روی تخت دراز کشید و خوابش برد. انگار هیچی.', 'text2.png', 'A2'),
(3, 'Каша из топора', 'Зако́нчил солда́т слу́жбу в а́рмии, и отпусти́ли его́ домо́й. В то вре́мя служи́ли до́лго – по 25 лет. Доро́га до до́ма да́льняя, уста́л солда́т, есть хо́чется. Ви́дит – дере́вня. Постуча́лся в дом:\r\n– Пусти́те ста́рого солда́та отдохну́ть!\r\nДверь откры́ла стару́ха.\r\n– Заходи́, – говори́т.\r\nЗашёл солда́т и спра́шивает:\r\n– А нет ли у тебя́, ба́бушка, чего́-нибу́дь пое́сть?\r\nСтару́ха была́ не бе́дная, но о́чень жа́дная. Вот она́ и отвеча́ет солда́ту:\r\n– Ох, до́брый челове́к, я и сама́ сего́дня ещё ничего́ не е́ла, сижу́ голо́дная.А солда́т чу́вствует, что в до́ме пирога́ми па́хнет. Тут уви́дел он в углу́ топо́р – и говори́т стару́хе:\r\n– Е́сли еды́ у тебя́ нет, то мо́жно свари́ть ка́шу из топора́.\r\nХозя́йка удиви́лась:\r\n– Как это – ка́шу из топора́ вари́ть?\r\n– А я тебе́ покажу́, е́сли дашь котёл.\r\nИнтере́сно ста́ло стару́хе, принесла́ она́ котёл. Солда́т нали́л туда́ воды́, в во́ду положи́л топо́р и поста́вил котёл с топоро́м на ого́нь. Пото́м доста́л из рюкзака́ ло́жку, помеша́л, попро́бовал.\r\n– Ну как? – спра́шивает стару́ха.\r\n– Отли́чный топо́р! Хоро́шая ка́ша бу́дет! – отвеча́ет солда́т. – Жаль то́лько, что посоли́ть не́чем.\r\n– Ну, соль у меня́ есть, посоли́.\r\nПринесла́ стару́ха соль. Солда́т посоли́л во́ду с топоро́м, сно́ва помеша́л, попро́бовал.\r\n– Хороша́ ка́ша! Жаль, крупы́ нет!\r\nТогда́ стару́ха – о́чень ей хоте́лось ка́шу из топора́ попро́бовать! – принесла́ и крупу́.\r\n– Положи́, солда́т, крупы́, ско́лько ну́жно.\r\nПоложи́л солда́т крупу́. Ва́рит ка́шу, ло́жкой в котелке́ поме́шивает. Попро́бовал...\r\n– Хороша́ ка́ша! Вот е́сли бы туда́ ещё и ма́сла немно́го...\r\nНашла́ стару́ха и ма́сло. Положи́ли ма́сла в ка́шу. Попро́бовал солда́т – и говори́т:– Гото́во! Дава́й, хозя́йка, хлеб, неси́ ми́ски, ло́жки. Бу́дем ка́шу есть!\r\nПринесла́ стару́ха хлеб, ми́ски, ло́жки.\r\nЕдя́т они́ ка́шу – вку́сно!\r\n– Вот не ду́мала, что мо́жно таку́ю хоро́шую ка́шу из топора́ свари́ть, – удивля́ется стару́ха. – А когда́ мы топо́р есть бу́дем?\r\n– Да, понима́ешь, ба́бушка, топо́р ещё не свари́лся. Я его́ с собо́й возьму́, по доро́ге доварю́ и поза́втракаю.\r\nПоложи́л солда́т топо́р в рюкза́к, попроща́лся с хозя́йкой и ушёл.', '2.mp3', 'سرباز خدمتش را در ارتش تمام کرد و به خانه فرستاده شد. در آن زمان، آنها مدت طولانی - 25 سال - خدمت کردند. راه خانه طولانی است، سرباز خسته و گرسنه است. روستایی را می‌بیند. در را کوبید:\r\n- بگذار سرباز پیر استراحت کند!\r\nپیرزنی در را باز کرد.\r\n«بیا تو،» می‌گوید.\r\nسربازی وارد شد و پرسید:\r\n- مادربزرگ، چیزی برای خوردن داری؟\r\nپیرزن فقیر نبود، اما خیلی حریص بود. بنابراین او به سرباز پاسخ می‌دهد:\r\n- اوه، مرد حسابی، من خودم امروز چیزی نخورده‌ام، اینجا گرسنه نشسته‌ام. و سرباز بوی پای در خانه می‌دهد. سپس تبری را در گوشه‌ای دید و به پیرزن گفت:\r\n– اگر غذا ندارید، می‌توانید فرنی را با تبر بپزید.\r\nمیزبان تعجب کرد:\r\n- منظورت چیه که از تبر فرنی بپزی؟\r\n- اگه دیگ رو بدی بهم نشونت میدم.\r\nپیرزن علاقه‌مند شد و یک دیگ آورد. سرباز آب را داخل آن ریخت، تبری را در آب گذاشت و دیگ را با تبر روی آتش گذاشت. سپس قاشقی از کوله پشتی اش بیرون آورد، آن را هم زد و امتحان کرد.\r\n- خب، چطوره؟ - پیرزن می پرسد.\r\n- تبر عالی! فرنی خوبی خواهد بود! - سرباز پاسخ می‌دهد. - فقط حیف که چیزی برای نمک زدن به آن وجود ندارد.\r\n- خب، نمک دارم، کمی اضافه کن.\r\nپیرزن نمک آورد. سرباز با تبر آب را نمک زد، دوباره آن را هم زد و چشید.\r\n- فرنی خوبه! حیف که غلات وجود ندارد!\r\nبعد پیرزن – او واقعاً می‌خواست فرنی درست شده از تبر را امتحان کند! - او مقداری غلات هم آورد.\r\n- سرباز، هر چقدر غلات که لازم داری، زمین بگذار.\r\nسرباز غلات را زمین گذاشت. او فرنی را می‌پزد و آن را در قابلمه با قاشق هم می‌زند. من امتحان کردم...\r\n- فرنی خوبه! کاش کمی روغن هم آنجا بود...\r\nپیرزن هم نفت پیدا کرد. آنها مقداری کره داخل فرنی ریختند. سرباز آن را امتحان کرد و گفت: «آماده است!» میزبان، کمی نان به من بده، چند کاسه و قاشق هم بیاور. بیایید فرنی بخوریم!\r\nپیرزن نان، کاسه و قاشق آورد.\r\nآنها فرنی می‌خورند - خوشمزه است!\r\nپیرزن با تعجب گفت: «اصلاً فکر نمی‌کردم بتوانی چنین فرنی خوبی را با تبر بپزی.» - و کی تبر را خواهیم خورد؟\r\n- بله، می‌بینی مادربزرگ، تبر هنوز جوش داده نشده است. من آن را با خودم می‌برم، در راه پختنش را تمام می‌کنم و صبحانه می‌خورم.\r\nسرباز تبر را در کوله پشتی خود گذاشت، از مهماندار خداحافظی کرد و رفت.', 'Каша.png', 'B1');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`) VALUES
(1, 'user'),
(2, 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('zVSyRtND0L2f5oTuFEgS994bWOHZXyHhrUNqHbSA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiaVVjbXpJTXhoeGFDSWpWMklXYW9ZZ3lrQ1MwUmQ3aFZSUm1iZUVBZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7czoxMzoiZ3JhbW1lcl90ZXN0cyI7YTozOntpOjA7YTo0OntzOjQ6Im5hbWUiO3M6MzU6ItCf0YDQuNC70LDQs9Cw0YLQtdC70YzQvdGL0LUgVGVzdCAxIjtzOjk6InF1ZXN0aW9ucyI7YTo1OntpOjA7aToxMDtpOjE7aTo3O2k6MjtpOjk7aTozO2k6NjtpOjQ7aTo4O31zOjc6ImFuc3dlcnMiO2E6MDp7fXM6MTU6Imxpa2VkX3F1ZXN0aW9ucyI7YTowOnt9fWk6MTthOjQ6e3M6NDoibmFtZSI7czozNToi0J/RgNC40LvQsNCz0LDRgtC10LvRjNC90YvQtSBUZXN0IDIiO3M6OToicXVlc3Rpb25zIjthOjU6e2k6MDtpOjY7aToxO2k6NztpOjI7aTo4O2k6MztpOjEwO2k6NDtpOjk7fXM6NzoiYW5zd2VycyI7YTowOnt9czoxNToibGlrZWRfcXVlc3Rpb25zIjthOjA6e319aToyO2E6NDp7czo0OiJuYW1lIjtzOjM1OiLQn9GA0LjQu9Cw0LPQsNGC0LXQu9GM0L3Ri9C1IFRlc3QgMyI7czo5OiJxdWVzdGlvbnMiO2E6NTp7aTowO2k6NztpOjE7aTo5O2k6MjtpOjg7aTozO2k6NjtpOjQ7aToxMDt9czo3OiJhbnN3ZXJzIjthOjA6e31zOjE1OiJsaWtlZF9xdWVzdGlvbnMiO2E6MDp7fX19fQ==', 1757502085);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `role` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `display_name`, `email`, `password`, `role`) VALUES
(2, 'mina', 'marezloum@gmail.com', '$2y$12$X8PAWevv/gtlKSW6TkJlRe954WvADyIdIeRV9coQTJ8PqKogx/LI2', 2),
(3, 'Shiny1333', 'shiny@gmail.com', '$2y$12$v8kFoY9C1eCPNvJ/MaKWBeQoB20CKUl5vtojeZmPjR4tabxobYS9e', 2);

-- --------------------------------------------------------

--
-- Table structure for table `user_questions`
--

CREATE TABLE `user_questions` (
  `id` int NOT NULL,
  `comment` text COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int NOT NULL,
  `parent_id` int DEFAULT NULL,
  `updated_at` timestamp NOT NULL,
  `created_at` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_questions`
--

INSERT INTO `user_questions` (`id`, `comment`, `user_id`, `parent_id`, `updated_at`, `created_at`) VALUES
(1, 'test', 2, NULL, '2025-05-04 05:53:00', '2025-05-04 05:53:00'),
(3, 'Shiny asking for food', 3, NULL, '2025-05-04 05:54:48', '2025-05-04 05:54:48'),
(4, 'test back from shiny', 3, 1, '2025-05-04 05:55:00', '2025-05-04 05:55:00'),
(5, 'ans1', 3, 3, '2025-05-04 05:59:56', '2025-05-04 05:59:56'),
(6, 'ans2', 3, 3, '2025-05-04 06:00:01', '2025-05-04 06:00:01'),
(7, 'ans3', 3, 3, '2025-05-04 06:00:04', '2025-05-04 06:00:04'),
(8, 'reply to ans1', 3, 5, '2025-05-04 06:06:09', '2025-05-04 06:06:09'),
(9, 'reply to the reply of ans1', 3, 8, '2025-05-04 06:06:23', '2025-05-04 06:06:23'),
(10, 'ans2 reply', 3, 6, '2025-05-04 06:06:33', '2025-05-04 06:06:33'),
(11, 'shiny second question', 3, NULL, '2025-05-04 06:24:50', '2025-05-04 06:24:50'),
(12, 'reply to ans1 to 1', 3, 5, '2025-05-04 06:30:43', '2025-05-04 06:30:43'),
(13, 'reply to main', 2, 1, '2025-05-04 06:31:30', '2025-05-04 06:31:30'),
(14, 'thanks shiny', 2, 4, '2025-05-04 06:32:02', '2025-05-04 06:32:02'),
(15, 'test2', 2, 1, '2025-05-04 06:33:49', '2025-05-04 06:33:49'),
(16, 'test3', 2, 1, '2025-05-04 06:33:59', '2025-05-04 06:33:59'),
(17, 'test4', 2, 1, '2025-05-04 06:34:14', '2025-05-04 06:34:14'),
(18, 't1', 2, 4, '2025-05-04 06:34:47', '2025-05-04 06:34:47'),
(19, 're', 2, 1, '2025-05-04 06:51:39', '2025-05-04 06:51:39'),
(20, 're re', 2, 19, '2025-05-04 06:51:47', '2025-05-04 06:51:47'),
(21, 're re re', 2, 20, '2025-05-04 06:52:08', '2025-05-04 06:52:08'),
(22, '1', 2, 1, '2025-05-04 06:53:11', '2025-05-04 06:53:11'),
(23, '44', 2, 1, '2025-05-04 06:55:17', '2025-05-04 06:55:17'),
(24, '44', 2, 1, '2025-05-04 06:55:47', '2025-05-04 06:55:47'),
(25, '323', 2, 1, '2025-05-04 06:55:52', '2025-05-04 06:55:52'),
(26, 'dsd', 2, 1, '2025-05-04 06:56:29', '2025-05-04 06:56:29'),
(27, 'kk', 2, 1, '2025-05-04 07:20:14', '2025-05-04 07:20:14'),
(28, 'jj', 2, 4, '2025-05-04 07:20:20', '2025-05-04 07:20:20'),
(29, 'fghj', 2, 28, '2025-05-04 07:20:29', '2025-05-04 07:20:29'),
(30, 'ff', 2, 4, '2025-05-04 07:20:46', '2025-05-04 07:20:46'),
(31, 'ffd', 2, 14, '2025-05-04 07:20:59', '2025-05-04 07:20:59'),
(32, 'rep1', 2, 1, '2025-05-04 07:22:20', '2025-05-04 07:22:20'),
(33, 'rep2', 2, 32, '2025-05-04 07:22:28', '2025-05-04 07:22:28'),
(34, 'rep3', 2, 33, '2025-05-04 07:22:39', '2025-05-04 07:22:39'),
(35, 'repl4', 2, 34, '2025-05-04 07:22:47', '2025-05-04 07:22:47'),
(36, 'wer1', 2, 1, '2025-05-04 07:22:54', '2025-05-04 07:22:54'),
(37, 'wer2', 2, 36, '2025-05-04 07:22:59', '2025-05-04 07:22:59'),
(38, 'wer3', 2, 37, '2025-05-04 07:23:04', '2025-05-04 07:23:04'),
(39, 'wer4', 2, 38, '2025-05-04 07:23:10', '2025-05-04 07:23:10'),
(40, 'ooijdioijdkotest', 2, NULL, '2025-05-05 03:56:14', '2025-05-05 03:56:14'),
(41, 'djaiudshuiahda', 2, 40, '2025-05-05 03:56:22', '2025-05-05 03:56:22'),
(42, 'dsfesf', 2, 41, '2025-05-05 03:56:38', '2025-05-05 03:56:38'),
(43, 'shiny answer', 3, 42, '2025-05-05 03:57:23', '2025-05-05 03:57:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id_category`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `grammer_answers`
--
ALTER TABLE `grammer_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `grammer_answers_users` (`user_id`);

--
-- Indexes for table `grammer_categories`
--
ALTER TABLE `grammer_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `grammer_questions`
--
ALTER TABLE `grammer_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `grammer_question_to_category` (`category_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `reading_answers`
--
ALTER TABLE `reading_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `answer_texts` (`text_id`),
  ADD KEY `answer_user` (`user_id`);

--
-- Indexes for table `reading_interactives`
--
ALTER TABLE `reading_interactives`
  ADD PRIMARY KEY (`id`),
  ADD KEY `interactive_texts` (`text_id`);

--
-- Indexes for table `reading_options`
--
ALTER TABLE `reading_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reading_questions`
--
ALTER TABLE `reading_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_texts` (`text_id`);

--
-- Indexes for table `reading_texts`
--
ALTER TABLE `reading_texts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `users_roles` (`role`);

--
-- Indexes for table `user_questions`
--
ALTER TABLE `user_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_questions_user` (`user_id`),
  ADD KEY `user_questions_parent` (`parent_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id_category` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grammer_answers`
--
ALTER TABLE `grammer_answers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `grammer_categories`
--
ALTER TABLE `grammer_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `grammer_questions`
--
ALTER TABLE `grammer_questions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reading_answers`
--
ALTER TABLE `reading_answers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `reading_interactives`
--
ALTER TABLE `reading_interactives`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `reading_options`
--
ALTER TABLE `reading_options`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reading_questions`
--
ALTER TABLE `reading_questions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `reading_texts`
--
ALTER TABLE `reading_texts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_questions`
--
ALTER TABLE `user_questions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `grammer_answers`
--
ALTER TABLE `grammer_answers`
  ADD CONSTRAINT `grammer_answers_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `grammer_questions`
--
ALTER TABLE `grammer_questions`
  ADD CONSTRAINT `grammer_question_to_category` FOREIGN KEY (`category_id`) REFERENCES `grammer_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reading_answers`
--
ALTER TABLE `reading_answers`
  ADD CONSTRAINT `answer_texts` FOREIGN KEY (`text_id`) REFERENCES `reading_texts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `answer_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reading_interactives`
--
ALTER TABLE `reading_interactives`
  ADD CONSTRAINT `interactive_texts` FOREIGN KEY (`text_id`) REFERENCES `reading_texts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reading_questions`
--
ALTER TABLE `reading_questions`
  ADD CONSTRAINT `question_texts` FOREIGN KEY (`text_id`) REFERENCES `reading_texts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_roles` FOREIGN KEY (`role`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_questions`
--
ALTER TABLE `user_questions`
  ADD CONSTRAINT `user_questions_parent` FOREIGN KEY (`parent_id`) REFERENCES `user_questions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_questions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
