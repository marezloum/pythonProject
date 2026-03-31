-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Mar 28, 2026 at 03:46 PM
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
-- Database: `visualdic`
--

-- --------------------------------------------------------

--
-- Table structure for table `aerospace_categories`
--

CREATE TABLE `aerospace_categories` (
  `id` int NOT NULL,
  `name_ru` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `name_en` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `name_fa` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aerospace_categories`
--

INSERT INTO `aerospace_categories` (`id`, `name_ru`, `name_en`, `name_fa`, `parent_id`, `sort_order`) VALUES
(1, 'Аэродинамика', 'Aerodynamics', 'آیرودینامیک', NULL, 1),
(2, 'Двигатели', 'Propulsion', 'پیشرانش', NULL, 2),
(3, 'Навигация', 'Navigation', 'ناوبری', NULL, 3);

-- --------------------------------------------------------

--
-- Table structure for table `aerospace_terms`
--

CREATE TABLE `aerospace_terms` (
  `id` int NOT NULL,
  `sort_index` int NOT NULL DEFAULT '0',
  `term_ru` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `term_en` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `term_fa` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `definition_ru` text COLLATE utf8mb4_general_ci,
  `definition_en` text COLLATE utf8mb4_general_ci,
  `definition_fa` text COLLATE utf8mb4_general_ci,
  `category_id` int DEFAULT NULL,
  `part_of_speech` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phonetic_ru` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phonetic_en` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `examples` text COLLATE utf8mb4_general_ci,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `difficulty_level` tinyint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aerospace_terms`
--

INSERT INTO `aerospace_terms` (`id`, `sort_index`, `term_ru`, `term_en`, `term_fa`, `definition_ru`, `definition_en`, `definition_fa`, `category_id`, `part_of_speech`, `phonetic_ru`, `phonetic_en`, `examples`, `image`, `difficulty_level`, `created_at`) VALUES
(1, 1, 'Аэродинамика', 'Aerodynamics', 'آیرودینامیک', 'Раздел механики, изучающий движение газов и сил, действующих на тела в потоке', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-03-08 19:48:33'),
(2, 2, 'Подъёмная сила', 'Lift', 'نیروی برآر', 'Сила, действующая на крыло и направленная перпендикулярно набегающему потоку', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-03-08 19:48:33'),
(3, 3, 'Сопло', 'Nozzle', 'نازل', 'Канал для ускорения потока газа в двигателе', NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, '2026-03-08 19:48:33');

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` int NOT NULL,
  `title` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `title_en` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `summary` text COLLATE utf8mb4_general_ci,
  `abstract` text COLLATE utf8mb4_general_ci,
  `abstract_en` text COLLATE utf8mb4_general_ci,
  `authors` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `authors_en` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `affiliation` text COLLATE utf8mb4_general_ci,
  `affiliation_en` text COLLATE utf8mb4_general_ci,
  `keywords` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `keywords_en` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `journal_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `journal_volume` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `journal_issue` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `journal_pages` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `issn` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `udc` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `doi` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `date_received` date DEFAULT NULL,
  `date_accepted` date DEFAULT NULL,
  `date_online` date DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `cc_license` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'CC BY',
  `views_count` int NOT NULL DEFAULT '0',
  `downloads_count` int NOT NULL DEFAULT '0',
  `type_id` int DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `articles`
--

INSERT INTO `articles` (`id`, `title`, `title_en`, `summary`, `abstract`, `abstract_en`, `authors`, `authors_en`, `affiliation`, `affiliation_en`, `keywords`, `keywords_en`, `image`, `journal_name`, `journal_volume`, `journal_issue`, `journal_pages`, `issn`, `udc`, `doi`, `date_received`, `date_accepted`, `date_online`, `year`, `month`, `cc_license`, `views_count`, `downloads_count`, `type_id`, `created_at`, `updated_at`) VALUES
(1, 'Грамматика русского языка: вид глагола и персидские эквиваленты', 'Russian Verb Aspect and Persian Equivalents: Grammar and Teaching', 'В статье рассматриваются соответствия между категорией вида в русском языке и способами её передачи в персидском. Анализируются типичные ошибки персоязычных учащихся. Приводятся рекомендации по подаче материала в учебных целях.', 'В статье рассматриваются соответствия между грамматической категорией вида в русском языке и способами её передачи в персидском. Отмечается, что отсутствие грамматической категории вида в персидском создаёт устойчивые трудности для персоязычных учащихся. Анализируются типичные ошибки в употреблении видовых форм русского глагола и предлагаются рекомендации по подаче материала в учебных целях. Исследование опирается на корпус учебных текстов и данные опроса преподавателей РКИ. Делается вывод о целесообразности последовательного введения видовых пар с опорой на персидские перифразы и контекст.', 'The article examines correspondences between the grammatical category of aspect in Russian and the ways it is expressed in Persian. The absence of a grammatical aspect category in Persian is shown to cause persistent difficulties for Persian-speaking learners. Typical errors in the use of Russian aspectual forms are analysed and teaching recommendations are offered. The study draws on a corpus of teaching texts and a survey of teachers of Russian as a foreign language. It is concluded that introducing aspectual pairs with support from Persian paraphrases and context is advisable.', 'И.В. Павленко, В.С. Егорова', 'Irina V. Pavlenko, Valentina S. Egorova', 'Национальный исследовательский университет «Высшая школа экономики», г. Москва, Россия', 'National Research University Higher School of Economics, Moscow, Russia', 'вид глагола; персидский язык; русский как иностранный; грамматика; сопоставительная лингвистика; методика преподавания.', 'verb aspect; Persian; Russian as a foreign language; grammar; contrastive linguistics; teaching methodology.', NULL, 'Вестник образования и науки. Русский язык как иностранный', '15', '1', '133–143', '2500-4255', '372.881.1', '10.17150/2500-4255.2021.15(1).133-143', '2019-10-31', '2021-02-19', '2021-03-09', 2024, 3, 'CC BY', 0, 0, 1, '2026-03-09 19:44:48', '2026-03-09 19:44:48'),
(2, 'Лексика делового общения: русско-персидские соответствия', 'Business Communication Lexicon: Russian-Persian Equivalents', 'Обзор лексических средств делового общения в русском и персидском языках. Практические рекомендации для переводчиков и бизнес-коммуникации.', 'Обзор лексических средств делового общения в русском и персидском языках. Практические рекомендации для переводчиков и бизнес-коммуникации.', 'Review of lexical means of business communication in Russian and Persian. Practical recommendations for translators and business communication.', 'Петров А.В.', 'Petrov A.V.', 'Московский государственный университет', 'Moscow State University', 'деловое общение; лексика; перевод; персидский язык.', 'business communication; lexicon; translation; Persian.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2024, 5, 'CC BY', 0, 1, 2, '2026-03-09 19:44:48', '2026-03-09 22:15:35'),
(3, 'Фразеологизмы в русском и персидском: сопоставительный анализ', 'Phraseologisms in Russian and Persian: Contrastive Analysis', 'Сопоставительный анализ фразеологизмов русского и персидского языков. Выявление общих и специфических черт.', 'Сопоставительный анализ фразеологизмов русского и персидского языков. Выявление общих и специфических черт.', 'Contrastive analysis of phraseologisms in Russian and Persian. Identification of common and specific features.', 'Сидорова Е.Н.', 'Sidorova E.N.', 'Санкт-Петербургский государственный университет', 'Saint Petersburg State University', 'фразеологизмы; сопоставительный анализ; русский язык; персидский язык.', 'phraseologisms; contrastive analysis; Russian; Persian.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2023, 11, 'CC BY', 2, 0, 3, '2026-03-09 19:44:48', '2026-03-09 22:14:23'),
(4, 'Типичные ошибки персоязычных учащихся в русской пунктуации', 'Typical Punctuation Errors of Persian-Speaking Learners of Russian', 'Методические рекомендации по преодолению пунктуационных ошибок у персоязычных учащихся.', 'Методические рекомендации по преодолению пунктуационных ошибок у персоязычных учащихся.', 'Methodological recommendations for overcoming punctuation errors among Persian-speaking learners.', 'Козлова О.П.', 'Kozlova O.P.', 'Российский университет дружбы народов', 'Российский университет дружбы народов', 'пунктуация; методика; русский как иностранный; персоязычные учащиеся.', 'punctuation; methodology; Russian as a foreign language; Persian-speaking learners.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2023, 7, 'CC BY', 0, 0, 4, '2026-03-09 19:44:48', '2026-03-09 19:44:48');

-- --------------------------------------------------------

--
-- Table structure for table `article_categories`
--

CREATE TABLE `article_categories` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article_categories`
--

INSERT INTO `article_categories` (`id`, `name`) VALUES
(1, 'Грамматика'),
(2, 'Лексика'),
(3, 'Методика'),
(4, 'Пунктуация'),
(5, 'Фразеология');

-- --------------------------------------------------------

--
-- Table structure for table `article_category_link`
--

CREATE TABLE `article_category_link` (
  `article_id` int NOT NULL,
  `category_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article_category_link`
--

INSERT INTO `article_category_link` (`article_id`, `category_id`) VALUES
(1, 1),
(2, 2),
(3, 2),
(1, 3),
(4, 3),
(4, 4),
(3, 5);

-- --------------------------------------------------------

--
-- Table structure for table `article_tags`
--

CREATE TABLE `article_tags` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article_tags`
--

INSERT INTO `article_tags` (`id`, `name`) VALUES
(1, 'русский как иностранный'),
(2, 'персидский язык'),
(3, 'сопоставительная лингвистика'),
(4, 'методика преподавания'),
(5, 'вид глагола'),
(6, 'деловое общение'),
(7, 'фразеологизмы');

-- --------------------------------------------------------

--
-- Table structure for table `article_tag_link`
--

CREATE TABLE `article_tag_link` (
  `article_id` int NOT NULL,
  `tag_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article_tag_link`
--

INSERT INTO `article_tag_link` (`article_id`, `tag_id`) VALUES
(1, 1),
(4, 1),
(1, 2),
(2, 2),
(3, 2),
(1, 3),
(3, 3),
(1, 4),
(4, 4),
(1, 5),
(2, 6),
(3, 7);

-- --------------------------------------------------------

--
-- Table structure for table `article_types`
--

CREATE TABLE `article_types` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article_types`
--

INSERT INTO `article_types` (`id`, `name`) VALUES
(1, 'Статья'),
(2, 'Обзор'),
(3, 'Исследование'),
(4, 'Методика');

-- --------------------------------------------------------

--
-- Table structure for table `avatars`
--

CREATE TABLE `avatars` (
  `id` int NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `avatars`
--

INSERT INTO `avatars` (`id`, `url`) VALUES
(1, '\"\"');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `image`) VALUES
(1, 'Овощи', 'vegetables.png'),
(2, 'Фрукты', 'fruits.png'),
(3, 'Бытовая техника', 'bitovTekhnika.png'),
(4, 'Одежды', 'clothes.png'),
(5, 'Концелярии', 'chancellery.png'),
(8, 'Транспорт', 'transport.png'),
(9, 'Профессии', '1747370140934.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `clickable_dictionary`
--

CREATE TABLE `clickable_dictionary` (
  `id` int NOT NULL,
  `imageSrc` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `shapes` json NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clickable_dictionary`
--

INSERT INTO `clickable_dictionary` (`id`, `imageSrc`, `title`, `shapes`) VALUES
(1, '/img/grocery-store.jpg', 'Овощи и фрукты', '[{\"top\": 12, \"left\": 15, \"title\": \"Тыква\", \"width\": 16, \"height\": 10}, {\"top\": 11, \"left\": 30, \"title\": \"Зеленый лук\", \"width\": 9, \"height\": 11}, {\"top\": 9, \"left\": 63, \"title\": \"Ананас\", \"width\": 12, \"height\": 13}, {\"top\": 11, \"left\": 75, \"title\": \"Огурец\", \"width\": 9, \"height\": 11}, {\"top\": 24, \"left\": 15, \"title\": \"Красный перец\", \"width\": 14, \"height\": 8}, {\"top\": 23, \"left\": 35, \"title\": \"Белокочанная капуста\", \"width\": 10, \"height\": 9}, {\"top\": 47, \"left\": 14, \"title\": \"Фасоль\", \"width\": 15, \"height\": 9}, {\"top\": 47, \"left\": 28, \"title\": \"Лук красный\", \"width\": 15, \"height\": 9}, {\"top\": 45, \"left\": 42, \"title\": \"Банан\", \"width\": 15, \"height\": 11}, {\"top\": 46, \"left\": 57, \"title\": \"Чеснок\", \"width\": 15, \"height\": 10}, {\"top\": 46, \"left\": 71, \"title\": \"Морковь\", \"width\": 15, \"height\": 10}, {\"top\": 55, \"left\": 12, \"title\": \"Огурец\", \"width\": 15, \"height\": 8}, {\"top\": 55, \"left\": 27, \"title\": \"Яблоко\", \"width\": 15, \"height\": 8}, {\"top\": 55, \"left\": 42, \"title\": \"Лимон\", \"width\": 15, \"height\": 8}, {\"top\": 55, \"left\": 58, \"title\": \"Баклажан\", \"width\": 15, \"height\": 8}, {\"top\": 55, \"left\": 73, \"title\": \"Апельсин\", \"width\": 15, \"height\": 8}, {\"top\": 62, \"left\": 8, \"title\": \"Лимон\", \"width\": 17, \"height\": 11}, {\"top\": 62, \"left\": 25, \"title\": \"Перец\", \"width\": 17, \"height\": 11}, {\"top\": 62, \"left\": 41, \"title\": \"Лук\", \"width\": 17, \"height\": 11}, {\"top\": 62, \"left\": 58, \"title\": \"Авокадо\", \"width\": 17, \"height\": 11}, {\"top\": 62, \"left\": 75, \"title\": \"Помидор\", \"width\": 17, \"height\": 11}]');

-- --------------------------------------------------------

--
-- Table structure for table `grammer_answers`
--

CREATE TABLE `grammer_answers` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `liked_questions` varchar(255) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '[]',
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
(10, 'Укажите форму сравнительной степени прилагательного \"добрый\".', 'добрее,добреее,более добрый,самый добрый', 'добрее', 2),
(11, 'Выберите правильную форму глагола: \"Он ___ в школу.\"', 'ходит,ходим,ходят,ходите', 'ходит', 3),
(12, 'Какое время у глагола \"читал\"?', 'настоящее,прошедшее,будущее,инфинитив', 'прошедшее', 3),
(13, 'Укажите вид глагола \"писать\".', 'совершенный,несовершенный,возвратный,модальный', 'несовершенный', 3),
(14, 'Выберите правильное местоимение: \"___ книга лежит на столе.\"', 'Мой,Моя,Моё,Мои', 'Моя', 4),
(15, 'Какое местоимение заменяет существительное?', 'я,мой,который,такой', 'который', 4),
(16, 'Выберите правильный предлог: \"Он живёт ___ Москве.\"', 'в,на,к,по', 'в', 5),
(17, 'Какой предлог употребляется с глаголом \"думать\"?', 'о,в,на,за', 'о', 5),
(18, 'Выберите правильную форму числительного: \"У меня ___ книги.\"', 'пять,пяти,пятью,о пяти', 'пять', 6),
(19, 'Как склоняется числительное \"два\" в женском роде?', 'два,две,двух,двум', 'две', 6),
(20, 'Какое слово является наречием?', 'быстрый,быстро,быстрее,быстрейший', 'быстро', 7);

-- --------------------------------------------------------

--
-- Table structure for table `historical_graph_links`
--

CREATE TABLE `historical_graph_links` (
  `id` int NOT NULL,
  `term_id` int NOT NULL,
  `from_node` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `to_node` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historical_graph_nodes`
--

CREATE TABLE `historical_graph_nodes` (
  `id` int NOT NULL,
  `term_id` int NOT NULL,
  `node_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `x` int DEFAULT '0',
  `y` int DEFAULT '0',
  `node_type` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'person',
  `date` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historical_life_reign`
--

CREATE TABLE `historical_life_reign` (
  `id` int NOT NULL,
  `term_id` int NOT NULL,
  `life_birth` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `life_death` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `reign_start` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `reign_end` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `reign_note` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contemporaries_json` text COLLATE utf8mb4_general_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `historical_life_reign`
--

INSERT INTO `historical_life_reign` (`id`, `term_id`, `life_birth`, `life_death`, `reign_start`, `reign_end`, `reign_note`, `contemporaries_json`) VALUES
(1, 7, '5 شهریور 1168 (26 آگوست 1789) درگذشت: 3 آبان 1212(4 نوامبر 1833)', NULL, '29 اسفند 1177(20 مارس 1799) پایان: 3 آبان 1212 (4نوامبر 1833) به عنوان نائب السلطنه و حاکم آذربایجان', NULL, NULL, NULL),
(2, 8, '1172ش. (1794م.) درگذشت:1230ش. (1852م.)', NULL, '1205ش. (1825م.) پایان: 1210ش. (1832م.) درتبریز و گرجستان', NULL, NULL, NULL),
(3, 9, '7 اسفند 1120 (26 فوریه 1742) درگذشت: 18 خرداد 1176(7 ژوئن 1797)', '1176-1158ش.( 1796-1779م.) یا 1176-1175ش. (1797-1796م.)', NULL, NULL, NULL, NULL),
(4, 10, '12 دسامبر 1777(22 آذر 1156) درگذشت: 19 نوامبر 1825 (28 آبان 1204)', NULL, '1801م. (1179ش.) پایان: 1825م. (1201 ش.)', NULL, NULL, NULL),
(5, 12, NULL, NULL, '1903م. (1281ش.) پایان: 1991م. (1309ش.)', NULL, NULL, NULL),
(6, 14, '7 سپتامبر 1812 (16 شهریور 1191)', 'بارادینو در100 کیلومتری مسکو', NULL, NULL, NULL, NULL),
(7, 16, '1945-1941 م. (1324-1320 ش.)', NULL, NULL, NULL, NULL, NULL),
(8, 18, '14 دسامبر 1825 (23 آذر 1204)', NULL, NULL, NULL, NULL, NULL),
(9, 19, NULL, NULL, '1773م. (1152ش.) تاریخ پایان: 1774م. (1153ش.)', NULL, NULL, NULL),
(10, 20, NULL, NULL, '1917 م. (1295 ش.) پایان: 1917م. (1296 ش.)', NULL, NULL, NULL),
(11, 22, '12 آگوست 1552 (11 مرداد 931) درگذشت: 13 آپریل 1605 (24 فروردین 984)', NULL, '1598 م. (976ش.) پایان: 1605م. (984ش.)', NULL, NULL, NULL),
(12, 23, '2 مارس 1931 (11 اسفند 1310)', NULL, '1953م. (1332ش.) پایان: 1999م. (1378ش.)', NULL, NULL, NULL),
(13, 24, NULL, NULL, '1917 پایان: 1922', NULL, NULL, NULL),
(14, 25, '4 ژانویه 1790 (15 دی 1168) درگذشت: 30 ژانویه 1829م. (10 بهمن 1207)', NULL, NULL, NULL, NULL, NULL),
(15, 29, '21 آوریل 1729 (1 اردیبهشت 1108) درگذشت: 6 نوامبر 1796 (16 آبان 1175)', NULL, '1762 م. (1141 ش.) پایان: 1796م. (1175 ش.)', NULL, NULL, NULL),
(16, 30, '5 آپریل 1684(17فروردین 1063) درگذشت: 6می 1727( 16اردیبهشت 1106)', NULL, '28 ژانویه 1725 (8 بهمن 1103) پایان: 6 می 1727 (16 اردیبهشت 1106)', NULL, NULL, NULL),
(17, 31, '24 می 1777 (4 خرداد 1156) درگذشت: 11 آپریل 1861 (22 فروردین 1240)', NULL, NULL, NULL, NULL, NULL),
(18, 32, '25 آگوست 1530 (909 ش.) درگذشت: 1584 م. (962ش.)', NULL, '1533-1584م. پایان: (912-962ش.)', NULL, NULL, NULL),
(19, 39, '988م. (388ش.)', NULL, NULL, NULL, NULL, NULL),
(20, 41, '8 سپتامبر 1380 )18 شهریور 759(', NULL, NULL, NULL, NULL, NULL),
(21, 42, '10 آپریل 1870 (21 فروردین 1249) درگذشت: 21 ژانویه 1924 (30 دی 1302)', NULL, '7 نوامبر 1917 (16 آبان 1296) پایان: دسامبر 1922 ( 1301ش.)', NULL, NULL, NULL),
(22, 44, NULL, NULL, '1903م. (1281ش.) پایان:1931م. (1309ش.)', NULL, NULL, NULL),
(23, 46, '1053م. (431 ش.) درگذشت: 1125م. (503 ش.)', NULL, '(1125-1066 م.) پایان: (503-444 ش.)', NULL, NULL, NULL),
(24, 48, '15 جولای 1240 (25 تیر 619)', NULL, NULL, NULL, NULL, NULL),
(25, 49, '1220م. (1221 در برخی منابع) 598ش. درگذشت: 14 نوامبر 1263م. (642ش.)', NULL, '1247م. (625 ش.) پایان: 1263م. (642ش.)', NULL, NULL, NULL),
(26, 50, '6 می 1868 (17 اردیبهشت 1247) درگذشت: 17 جولای 1918', NULL, '20 اکتبر 1894 (28 مهر 1273) پایان: 2 می 1917 (26 تیر 1297)', NULL, NULL, NULL),
(27, 55, '20 سپتامبر 1754م. (29 شهریور 1133) درگذشت: 12 مارس 1801م. ( 21 اسفند 1179)', NULL, '1796م. (1174ش.) پایان: 1801م. (1180ش.)', NULL, NULL, NULL),
(28, 57, '30 می 1672 (10 خرداد 1051) درگذشت: 28 ژانویه 1725 (8 بهمن 1103)', NULL, '27 آپریل 1682 (8 اردیبشهت 1061) پایان: 22 اکتبر 1721 (8 بهمن 1103)', NULL, NULL, NULL),
(29, 59, '1739م. (1118ش.) درگذشت: 1791م. (1169ش.)', NULL, NULL, NULL, NULL, NULL),
(30, 60, '1630 م. ( 1008 ش.) درگذشت: 1671م. (1049ش. )', '1671-1670م. فرمانده قیام قزاقها', NULL, NULL, NULL, NULL),
(31, 61, '1869م. (1247ش.) درگذشت: 1916م. (1294ش.)', NULL, NULL, NULL, NULL, NULL),
(32, 63, '12 جولای 1596 (21 تیر 975) درگذشت: 13جولای 1645 (23 تیر 1024)', '1645-1613م. (1024-991 ش.)', NULL, NULL, NULL, NULL),
(33, 65, NULL, NULL, '9 فوریه 1904(19 بهمن 1282) پایان: 5 سپتامبر 1905 (14 شهریور 1284)', NULL, NULL, NULL),
(34, 67, '؟ درگذشت: 879 م. (241 ش.)', '879-862م. (257-240ش.)', NULL, NULL, NULL, NULL),
(35, 68, NULL, NULL, 'محمد بن عبدالرحمن ( امویان) پایان: شاه تهماسب یکم- شاه عباس یکم', NULL, NULL, NULL),
(36, 73, 'در 21 دسامبر 1879 ( 30 آذر 1258) درگذشت: 5 مارس 1953 (1332ش.)', NULL, '1922م. (1301ش.) پایان: دسامبر 1953م. (1332ش.)', NULL, NULL, NULL),
(37, 76, '3 آپریل 1894 (14 فروردین 1273) درگذشت: 11 سپتامبر 1971 (20 شهریور 1350)', NULL, '1956 م. (1332ش.) پایان: 1964م. (1343ش.)', NULL, NULL, NULL),
(38, 81, '5 شهریور 1168 (26 آگوست 1789) درگذشت: 3 آبان 1212(4 نوامبر 1833)', NULL, '29 اسفند 1177(20 مارس 1799) پایان: 3 آبان 1212 (4نوامبر 1833) به عنوان نائب السلطنه و حاکم آذربایجان', NULL, NULL, NULL),
(39, 82, '1172ش. (1794م.) درگذشت:1230ش. (1852م.)', NULL, '1205ش. (1825م.) پایان: 1210ش. (1832م.) درتبریز و گرجستان', NULL, NULL, NULL),
(40, 83, '7 اسفند 1120 (26 فوریه 1742) درگذشت: 18 خرداد 1176(7 ژوئن 1797)', '1176-1158ش.( 1796-1779م.) یا 1176-1175ش. (1797-1796م.)', NULL, NULL, NULL, NULL),
(41, 84, '12 دسامبر 1777(22 آذر 1156) درگذشت: 19 نوامبر 1825 (28 آبان 1204)', NULL, '1801م. (1179ش.) پایان: 1825م. (1201 ش.)', NULL, NULL, NULL),
(42, 86, NULL, NULL, '1903م. (1281ش.) پایان: 1991م. (1309ش.)', NULL, NULL, NULL),
(43, 88, '7 سپتامبر 1812 (16 شهریور 1191)', 'بارادینو در100 کیلومتری مسکو', NULL, NULL, NULL, NULL),
(44, 90, '1945-1941 م. (1324-1320 ش.)', NULL, NULL, NULL, NULL, NULL),
(45, 92, '14 دسامبر 1825 (23 آذر 1204)', NULL, NULL, NULL, NULL, NULL),
(46, 93, NULL, NULL, '1773م. (1152ش.) تاریخ پایان: 1774م. (1153ش.)', NULL, NULL, NULL),
(47, 94, NULL, NULL, '1917 م. (1295 ش.) پایان: 1917م. (1296 ش.)', NULL, NULL, NULL),
(48, 96, '12 آگوست 1552 (11 مرداد 931) درگذشت: 13 آپریل 1605 (24 فروردین 984)', NULL, '1598 م. (976ش.) پایان: 1605م. (984ش.)', NULL, NULL, NULL),
(49, 97, '2 مارس 1931 (11 اسفند 1310)', NULL, '1953م. (1332ش.) پایان: 1999م. (1378ش.)', NULL, NULL, NULL),
(50, 98, NULL, NULL, '1917 پایان: 1922', NULL, NULL, NULL),
(51, 99, '4 ژانویه 1790 (15 دی 1168) درگذشت: 30 ژانویه 1829م. (10 بهمن 1207)', NULL, NULL, NULL, NULL, NULL),
(52, 103, '21 آوریل 1729 (1 اردیبهشت 1108) درگذشت: 6 نوامبر 1796 (16 آبان 1175)', NULL, '1762 م. (1141 ش.) پایان: 1796م. (1175 ش.)', NULL, NULL, NULL),
(53, 104, '5 آپریل 1684(17فروردین 1063) درگذشت: 6می 1727( 16اردیبهشت 1106)', NULL, '28 ژانویه 1725 (8 بهمن 1103) پایان: 6 می 1727 (16 اردیبهشت 1106)', NULL, NULL, NULL),
(54, 105, '24 می 1777 (4 خرداد 1156) درگذشت: 11 آپریل 1861 (22 فروردین 1240)', NULL, NULL, NULL, NULL, NULL),
(55, 106, '25 آگوست 1530 (909 ش.) درگذشت: 1584 م. (962ش.)', NULL, '1533-1584م. پایان: (912-962ش.)', NULL, NULL, NULL),
(56, 113, '988م. (388ش.)', NULL, NULL, NULL, NULL, NULL),
(57, 115, '8 سپتامبر 1380 )18 شهریور 759(', NULL, NULL, NULL, NULL, NULL),
(58, 116, '10 آپریل 1870 (21 فروردین 1249) درگذشت: 21 ژانویه 1924 (30 دی 1302)', NULL, '7 نوامبر 1917 (16 آبان 1296) پایان: دسامبر 1922 ( 1301ش.)', NULL, NULL, NULL),
(59, 118, NULL, NULL, '1903م. (1281ش.) پایان:1931م. (1309ش.)', NULL, NULL, NULL),
(60, 120, '1053م. (431 ش.) درگذشت: 1125م. (503 ش.)', NULL, '(1125-1066 م.) پایان: (503-444 ش.)', NULL, NULL, NULL),
(61, 122, '15 جولای 1240 (25 تیر 619)', NULL, NULL, NULL, NULL, NULL),
(62, 123, '1220م. (1221 در برخی منابع) 598ش. درگذشت: 14 نوامبر 1263م. (642ش.)', NULL, '1247م. (625 ش.) پایان: 1263م. (642ش.)', NULL, NULL, NULL),
(63, 124, '6 می 1868 (17 اردیبهشت 1247) درگذشت: 17 جولای 1918', NULL, '20 اکتبر 1894 (28 مهر 1273) پایان: 2 می 1917 (26 تیر 1297)', NULL, NULL, NULL),
(64, 129, '20 سپتامبر 1754م. (29 شهریور 1133) درگذشت: 12 مارس 1801م. ( 21 اسفند 1179)', NULL, '1796م. (1174ش.) پایان: 1801م. (1180ش.)', NULL, NULL, NULL),
(65, 131, '30 می 1672 (10 خرداد 1051) درگذشت: 28 ژانویه 1725 (8 بهمن 1103)', NULL, '27 آپریل 1682 (8 اردیبشهت 1061) پایان: 22 اکتبر 1721 (8 بهمن 1103)', NULL, NULL, NULL),
(66, 133, '1739م. (1118ش.) درگذشت: 1791م. (1169ش.)', NULL, NULL, NULL, NULL, NULL),
(67, 134, '1630 م. ( 1008 ش.) درگذشت: 1671م. (1049ش. )', '1671-1670م. فرمانده قیام قزاقها', NULL, NULL, NULL, NULL),
(68, 135, '1869م. (1247ش.) درگذشت: 1916م. (1294ش.)', NULL, NULL, NULL, NULL, NULL),
(69, 137, '12 جولای 1596 (21 تیر 975) درگذشت: 13جولای 1645 (23 تیر 1024)', '1645-1613م. (1024-991 ش.)', NULL, NULL, NULL, NULL),
(70, 139, NULL, NULL, '9 فوریه 1904(19 بهمن 1282) پایان: 5 سپتامبر 1905 (14 شهریور 1284)', NULL, NULL, NULL),
(71, 141, '؟ درگذشت: 879 م. (241 ش.)', '879-862م. (257-240ش.)', NULL, NULL, NULL, NULL),
(72, 142, NULL, NULL, 'محمد بن عبدالرحمن ( امویان) پایان: شاه تهماسب یکم- شاه عباس یکم', NULL, NULL, NULL),
(73, 147, 'در 21 دسامبر 1879 ( 30 آذر 1258) درگذشت: 5 مارس 1953 (1332ش.)', NULL, '1922م. (1301ش.) پایان: دسامبر 1953م. (1332ش.)', NULL, NULL, NULL),
(74, 150, '3 آپریل 1894 (14 فروردین 1273) درگذشت: 11 سپتامبر 1971 (20 شهریور 1350)', NULL, '1956 م. (1332ش.) پایان: 1964م. (1343ش.)', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `historical_media`
--

CREATE TABLE `historical_media` (
  `id` int NOT NULL,
  `term_id` int NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'image',
  `label` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `path` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historical_rulers`
--

CREATE TABLE `historical_rulers` (
  `id` int NOT NULL,
  `country` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `name_fa` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dynasty` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `start_year` int DEFAULT NULL,
  `end_year` int DEFAULT NULL,
  `jalali_start` int DEFAULT NULL,
  `jalali_end` int DEFAULT NULL,
  `portrait` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `events` text COLLATE utf8mb4_general_ci,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historical_sync_table`
--

CREATE TABLE `historical_sync_table` (
  `id` int NOT NULL,
  `term_id` int NOT NULL,
  `iran` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `russia` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `years` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historical_terms`
--

CREATE TABLE `historical_terms` (
  `id` int NOT NULL,
  `sort_index` int NOT NULL DEFAULT '0',
  `headword_ru` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `stress` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `date_gregorian` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `date_solar` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `equivalent_fa` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `qr_code` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `interpretation` text COLLATE utf8mb4_general_ci,
  `short` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `definition` text COLLATE utf8mb4_general_ci,
  `history` text COLLATE utf8mb4_general_ci,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `historical_terms`
--

INSERT INTO `historical_terms` (`id`, `sort_index`, `headword_ru`, `stress`, `date_gregorian`, `date_solar`, `equivalent_fa`, `qr_code`, `interpretation`, `short`, `definition`, `history`, `image`, `created_at`) VALUES
(1, 1, 'Аббас Мирза', NULL, '1789–1833', NULL, 'عباس میرزا', NULL, 'عباس میرزا فرزند فتحعلی شاه قاجار و فرمانده سپاه ایران در جنگ‌های ایران و روسیه است.', 'Наследный принц Ирана, главнокомандующий в русско-персидских войнах', NULL, NULL, NULL, '2026-03-08 20:22:01'),
(2, 2, 'Александр I', NULL, '1777–1825', NULL, 'الکساندر یکم', NULL, 'Александр I Павлович — император России с 1801 по 1825 год. Проводил активную внешнюю политику на Кавказе и в Персии.', 'Император Всероссийский в эпоху русско-персидских войн', NULL, NULL, NULL, '2026-03-08 20:22:01'),
(3, 3, 'Боярин', NULL, '', NULL, 'بویار', NULL, 'Боярин — член старшей дружины князя, позднее представитель высшей аристократии. В персидских источниках часто переводится как «замин дар бозورг».', 'Представитель высшей аристократии в Древней Руси и Московском государстве', NULL, NULL, NULL, '2026-03-08 20:22:01'),
(4, 4, 'Гюлистанский мир', NULL, '1813', NULL, 'عهدنامه گلستان', NULL, 'Гюлистанский мирный договор 1813 года закрепил переход к России части Закавказья (Дагестан, Грузия, Абхазия и др.).', 'Договор между Россией и Ираном, завершивший первую русско-персидскую войну', NULL, NULL, NULL, '2026-03-08 20:22:01'),
(5, 5, 'Туркманчайский мир', NULL, '1828', NULL, 'عهدنامه ترکمانچای', NULL, 'Туркманчайский договор закрепил переход к России Эриванского и Нахичеванского ханств.', 'Договор 1828 года, завершивший вторую русско-персидскую войну', NULL, NULL, NULL, '2026-03-08 20:22:01'),
(6, 0, 'Аббас Мирза ', NULL, '1789-1833', '1212-1168', 'عباس میرزا ', NULL, 'عباس میرزا فرزند فتحعلی شاه قاجارو فرمانده ی سپاه ایران در جنگهای ده ساله ی ایران و روسیه است. فتحعلی شاه در سال دوم سلطنت خود یعنی در سال 1178 ش. عباس میرزا را که در آن زمان ده ساله بود، ولیعهد خود کرد و نایب السلطنه لقب داد. شهرت نام وی به علت مجاهدت های او در جنگ  های ایران و روسیه است. در اواخر سال 1803 م. (1182ش.) روس ها به ایروان حمله کردند و عباس میرزا نایب السلطنه که در آن زمان فرمانروای آذربایجان بود، به منظور مقابله با روس ها راهی ایروان شد. عباس میرزای شانزده ساله به مدت ده سال در برابر نیروهای روس مقاومت کرد. در طول این ده سال روس ها چندین سردار عوض کردند و به پشتیبانی لشکرخود فرستادند. ازجمله ی آنها می توان به سیسیانُف* و یِرملُف* اشاره کرد و همچنین نبردهایی از جمله نبرد اصلاندوز، نبرد آچمزین، نبرد خانشین بین ایران و روسیه درگرفت و عهدنامه هایی ازجمله گنجه*، رشت*، گلستان*، ترکمانچای* امضا شد . اما ضعف حکومت مرکزی و نیروهای نظامی باعث شدکه نهایتا این جنگ ها با امضای عهدنامه گلستان* به اتمام برسند. عباس میزرا قبل از مرگ پدر درگذشت و به سلطنت نرسید و پسرش محمد میرزا جانشین وی شد.', '.عباس میرزا فرزند فتحعلی شاه قاجارو فرمانده ی سپاه ایران در جنگ های ده ساله ی ایران و روسیه است.', NULL, NULL, NULL, '2026-03-10 06:24:24'),
(7, 1, 'Аббас Мирза', NULL, '1789-1833', NULL, '', NULL, 'عباس میرزا [1212-1168]\r\n\r\nعباس میرزا فرزند فتحعلی شاه قاجارو فرماندهی سپاه ایران در جنگهای دهسالهی ایران و روسیه است. فتحعلی شاه در سال دوم سلطنت خود یعنی در سال 1178 ش. عباس میرزا را که در آن زمان ده ساله بود، ولیعهد خود کرد و نایب السلطنه لقب داد. شهرت نام وی به علت مجاهدتهای او در جنگهای ایران و روسیه است. در اواخر سال 1803 م. (1182ش.) روسها به ایروان حمله کردند و عباس میرزا نایب السلطنه که در آن زمان فرمانروای آذربایجان بود، به منظور مقابله با روسها راهی ایروان شد. عباس میرزای شانزده ساله به مدت ده سال در برابر نیروهای روس مقاومت کرد. در طول این ده سال روسها چندین سردار عوض کردند و به پشتیبانی لشکرخود فرستادند. ازجملهی آنها می توان به سیسیانُف* و یِرملُف* اشاره کرد و همچنین نبردهایی از جمله نبرد اصلاندوز، نبرد آچمزین، نبرد خانشین بین ایران و روسیه درگرفت و عهدنامههایی ازجمله گنجه*، رشت*، گلستان*، ترکمانچای* امضا شد . اما ضعف حکومت مرکزی و نیروهای نظامی باعث شدکه نهایتا این جنگها با امضای عهدنامه گلستان* به اتمام برسند. عباس میزرا قبل از مرگ پدر درگذشت و به سلطنت نرسید و پسرش محمد میرزا جانشین وی شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(8, 2, 'Ага Мир Фаттах Табатабаи', NULL, '1794-1853', NULL, '', NULL, '[1230-1172] آقامیرفتاح طباطبایی\r\n\r\nشخصیت سیاسی-مذهبی صاحبنامی که بهواسطهی خوش خدمتی به ارتش روسیه در تاریخ روابط ایران و روسیه مطرح شده است. وی فرزند میرزایوسف، عالمی محترم در تبریز بود که خاندانش اعتبار و نفوذ زیادی در آن شهر داشتند. در جریان محاصره تبریز توسط قوای روس، آقامیرفتاح 4 گروه شیعی تشکیل داد و به استقبال لشکر روس شتافت و درهای شهر را به روی ژنرال اریستُف گشود. این کار وی خیانت بزرگی محسوب شد و ضربهی بزرگی به حیثیت دولت قاجار زد. خوش خدمتیهای وی به دولت روسیه قبل و بعد از این واقعه باعث شد که اورا به تفلیس منتقل کنند و تحت حمایت مستقیم ژنرال پاسکویچ قرار بگیرد. روسها به آقا میرفتاح قول دادندکه املاک و داراییهای وی در ایران توسط سفیر روسیه در دربار قاجار حفاظت شود و مستمریای به میزان «سالانه دوهزار اشرفی» برایش مقررکردند. در خرداد 1207 آقا میرفتاح به عضویت نهادی نوبنیاد به نام کمیته قفقاز درآمد که قرار بود اطلاعات آماری اهالی مسلمان آن منطقه را گردآوری کند و تدابیری برای مدیریت امور آنان همنوا با سیاستهای اداری روسیه پیشنهادکند. چندی بعد آقامیرفتاح، طرح پیشنهادی خود راکه آراسته به موعظه ای در ترغیب مسلمانان برای تمکین به حکومت تزار بود، به فرمانروای قفقاز ارائه کرد. او در این طرح درکنار درخواستهای معین برای برقراری مستمری و دریافت خانه و ملک، برقراری مواجب و مستمری دولتی برای علمای موافق این طرح را نیز خواستار شده بود. افزون براین، خواستار آن شده بود که خود، مرجع نهایی و مطلق درمسائل دینی شیعیان قفقاز باشد و رابطه و مناسبات او با حکومت در یک چارچوب رسمی تدوین شود. پاسکویچ خواستههای آقامیرفتاح را پذیرفت و افزون برآن ملکی نیز در تفلیس به او اعطا کرد که در سالهای بعد به باغ مجتهد موسوم گشت. اماچندی بعد یعنی درسال 1210 ش. ژنرال پاسکویچ که پشتیبان اصلی آقامیرفتاح درحکومت روسی قفقاز بود، به لهستان اعزام شد و پس جانشینی بارون روزن تمامی مناسبات برهم ریخت تاجایی که آقامیرفتاح درخواست بازگشت به ایران را داد که از سوی دولت روسیه رد شد و در نهایت در سال 1220ش. به تبریز بازگشت.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(9, 3, 'Ага Мухаммед хан Каджар', NULL, '1741-1797', NULL, '', NULL, 'آغامحمد خان قاجار[1176-1120]\r\n\r\nمؤسس دودمان قاجاریه در ایران است. وی فرزند محمّدحسن خان رئیس طایفهی اشاقهباش بود. آنگونه که در تاریخ آمده است وی را اخته کرده بودند، اما بهدلیل ترس از آغامحمدخان هیچ مورخی به وضوح دلیل را ذکر نکرده است. از نظر برخی از تاریخ نگاران او بهدلیل ارتباط با زنان حرمسرای زندیه توسط عادلشاه اخته شده است. روایت دیگردلیل اخته شدن را مشکلات دشمنان با محمدحسنخان پدر او و رئیس ایل قاجار می دانند. وی تا قبل ازمرگ کریمخان در دربار زندیه اسیر بود و بلافاصله پس از مرگ او، به سمت تهران عظیمت کرده و در ورامین اعلام سلطنت کرد. پادشاهی خونین وی بر ایران همزمان با سطلنت تزار پاول اول* در روسیه بود. در آن زمان با وجود عقبنشینی ارتش روسیه از مناطق اشغالی ایران، آغامحمدخان برای گرفتن انتقام، دستور داد که تمامی اسرای روس تباری که در جریان فتح تفلیس به اسارت درآمده بودند قتل عام شوند و تمام روسهایی که در مناطق انزلی، بادکوبه و دربند ساکن شده بودند را به زنجیرکشیده و به تهران بفرستند. او در اسفند 1175 مصادف با فوریه 1797 لشگرکشی کرده و وارد قفقاز شد و در ساحل رود ارس اردو زد. طبق توافق با حاکم شوشی (شوشا) مبنی برعدم کشتار در آن شهر، شوشی را تسخیرکرد و در آنجا مستقرشد و خود را مهیای لشکرکشی به تفلیس کرد. آغامحمدخان درحالیکه در اوج قدرت خود برای حمله به تفلیس قرار داشت، در تاریخ 18 خرداد 1176 (8 ژوئن 1797 ) توسط دوتن از پیشخدمتان خود کشته شد. وی در هنگام مرگ 57 سال داشت و 18 سال بر ایران سلطنت کرده بود. اما برخی منابع دوران جنگهای آغامحمدخان را جزء سلطنت وی نمیدانند و از زمان تاجگذاری رسمی وی را پادشاه می دانند و این دوران را یکسال قلمداد می کنند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(10, 4, 'Алекса́ндр I', NULL, '1777-1825', '1204-1156', 'الکساندر اول', NULL, 'تزار الکساندر اول پادشاه روسیه و فرزند بزرگ پاول اول* بود. به حکومت رسیدن وی برابرشد با آغاز جنگهای دهساله ایران و روسیه. برای دولت او منطقهی قفقاز اهمیت استراتژیکی داشت، به همین خاطر تزار درسال 1803م. (1181ش.) ژنرال سیسیانُف*را با اختیارتام به منظور پسگرفتن قفقاز از ایران روانه آن منطقه کرد. در زمان سلطنت وی جنگ میان فرانسه و روسیه نیزدرگرفت،که درنهایت به دلیل تلفات بسیار زیاد نیروهای روسی، تزار الکساندر اول از ناپلئون تقاضای آتش بس کرد و در منطقه تیلسیت به دیدار امپراتور فرانسه رفت. امضای معاهدهی تیلسیت* درواقع مساوی شد باخیانت ناپلئون به ایران. در زمان سلطنت وی اصلاحات زیادی در روسیه صورت گرفت از جمله: انحلال پلیس مخفی، حذف ممنوعیت سفربه خارج، حذف فرایند سانسور کتابها و .... از جمله مهمترین اتفاقاتی که در دوران سلطنت وی در روسیه رخ داد جنگ میهنی* و پیروزی تاریخی ارتش روسیه بر قوای ناپلئون بوده است. وی پس از 24 سال سلطنت بر روسیه در سن 48 سالگی براثر بیماری درگذشت و برادرش نیکلای اول جانشین او شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(11, 5, 'Ба́рщина', NULL, NULL, NULL, 'بارشینا', NULL, 'بارشینا مالیاتی بود که به صورت کار پرداخت میشد. برای پرداخت بارشینا دهقان موظف بود که برای صاحب زمین کار کند، و این کار صرفا کار روی زمین کشاورزی نبود، ممکن بود کار در خانهی صاحب زمین نیز باشد. در برخی منابع آمده است که بارشینا سه روز در هفته بوده است، به طوریکه دهقان میتوانست سه روز دیگر را برای خود کار کند و یک روز را نیز به عبادت بپردازد. در دورهی سلطنت کاترین کبیر* تعداد روزهای بارشینا به بیش از سه روز افزایش یافت.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(12, 6, 'Большевики́', NULL, '1903-1991', '1309-1281', 'بلشویکها', NULL, 'پیروان بلشویسم- جریان سیاسی رادیکال چپ- که با سازش و تحمل مخالف هستند. مبانی نظری بلشویسم بر اساس مارکسیسم-لنینیسم و اصول ایدئولوژیکی سازمانی و تاکتیکی نوشته شده توسط لنین بنا شده است. بلشویسم به عنوان یک جریان سیاسی در سال 1903م. (1281ش.) در یازدهمین کنگره حزب کارگر سوسیال دموکرات روسیه در نتیجه اختلاف نظر شرکت کنندگان در کنگره در حل مشکلات نظریه و تاکتیکهای مبارزه سیاسی و همچنین عضویت در حزب به وجود آمد. رهبران گروههای تشکیل شده لنین* و مارتف بودند. لنین* و همفکرانش معتقد بودند که حزب باید سازمانی از انقلابیون حرفهای باشد که با قوانین سفت و سخت اداره شود وتابع دستگاههای حکومتی باشد و مخالفان آنها معتقد بودند که عضو حزب موظف است با حزب همکاری داشته باشد و\r\n\r\nتحت رهبری سازمان حزب کار کند. طرفداران لنین* اکثریت آرا را بدست آوردند و بُلشویک نامیده شدند و مخالفان آنها اقلیت یا منشویک* خوانده شدند. بلشویکها توجه ویژهای به تبلیغات داشتند و نظرات خود را از طریق مطبوعات حزبی به مردم منتقل میکردند. در اکتبر 1917 م. (1296ش.) بلشویکها در پتروگراد انقلاب اکتبر* را رهبری کردند، به همین دلیل در برخی از منابع از این انقلاب به عنوان قیام بلشویکها یاد میشود. از بهار سال 1917م. (1296ش.) نام این حزب تبدیل به حزب سوسیال دموکرات بلشویکی میشود. در دوران شوروی واژه ای تحت عنوان \" بلشویک قدیمی\" وجود داشت و به افرادی اطلاق میشد که قبل از سال 1917م. (1296ش.) به عضویت حزب درآمده بودند. کلمهی بلشویک در آن دوران معنی ای برابر با قهرمان داشت. همچنین مرسوم بود که بلشویکها را لنینیست یا لنینیستهای وفادار میخواندند. در روسیهی امروزی کلمه ی بلشویک تنها در نام یکی از احزاب رادیکال چپ یعنی حزب ملی بلشویک وجود دارد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(13, 7, 'Большо́й терро́р (Еж́овщина)', NULL, '1936-1938', NULL, '', NULL, 'تصفیهی خونین ]1317-1315[\r\n\r\nاصطلاحی است که به سرکوبها و کشتار سالهای 1936-1938م. اطلاق میشود. در این دوران طبق دستور استالین* تمامی افرادی که به گونهای مخالف حزب بودند محکوم به اعدام و یا حبس در اردوگاههای کاراجباری می شدند. به واسطهی این تصمیم بسیاری از افراد سیاسی مهم، دانشمندان و متخصصان و عامهی مردم پس از محکومیت در دادگاه های ساختگی کشته یا بازداشت میشدند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(14, 8, 'Бороди́нское сраже́ние', NULL, '1812', '1191', 'نبرد بارادینو', NULL, 'بارادینو (بورودینو) نبردی است که بین ارتش فرانسه و روسیه در منطقهی بارادینو در یکصد کیلومتری غرب مسکو درگرفت. طرفین تقریبا با نیروهای برابر وارد جنگ شدند: روسها به فرماندهی کوتوزُف* 132 هزار نفر با 624 توپ و فرانسویها 135 هزار نفر با 590 توپ،که در مجموع بیش از 70 هزار نفر از طرفین جان خود را از دست دادند. در روسیه بارادینو یک پیروزی روحیهبخش بر دشمن تلقی میشود. پس از این نبرد، علیرغم عقبنشینی روسیه و ورود فرانسویها به مسکو، ارتش ناپلئون نتوانست توانایی رزمی و روحیهی جنگندگی سابق خود را حفظ کند. انعکاس رویدادهای قهرمانانه مربوط به این نبرد را میتوان در بسیاری از آثار ادبی و هنری روسیه دید، مانند: رمان حماسی \"جنگ و صلح\" اثر لف نیکلایویچ تالستوی و شعر\"بارادینو\" اثر میخاییل یورییویچ لرمانتوف.\r\n\r\nСм. Оте́чественная война́', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(15, 9, 'Боя́р (боя́рин)', NULL, NULL, NULL, 'بزرگ-مالک (عمده -مالک)، درباری', NULL, 'کلمهای چند معنایی است که در برخی متون فارسی بویار ترجمه شده است. اما این کلمه در متون روسی در دوران مختلف بیان کننده مفاهیم مختلفی است که در ادامه به آنها اشاره می شود:\r\n\r\nبزرگ-مالک (عمده-مالک)\r\n\r\nیک زمیندار بزرگ که نمایندهی قشر بالای فئودالها در روس باستان بوده است. این افراد در مدیریت دولت، پس از حاکمان بزرگ، جایگاه دوم را به خود اختصاص میدادند و در دربار به امور اقتصادی و املاک حاکمان رسیدگی میکردند. آنها تابع حاکمان بزرگ بودند و خود نیز زیردستانی برای اداره امور داشتند.\r\n\r\nبایار\r\n\r\nدر دورهی تجزیهی فئودالی (قرنهای 11-15م.) با تضعیف قدرت حاکم ها، قدرت اقتصادی و نفوذ سیاسی بایارها افزایش یافت. در جمهوری فئودالی نوگاراد آنها در واقع بر ایالت ها حکومت میکردند. در قرن چهاردهم در زمان شکلگیری دولت متمرکز روسیه، اموال و امتیازات سیاسی بایارها به طور قابل توجهی محدود شد. در قرن 15تا 17م. با شکل گیری دومای بایارها (боярская дума ) آنها حق شرکت در جلسات رسمی دولتی و مشارکت در امور اصلی، اداری، قضایی و نظامی را بدست آوردند. البته در این دوران عنوان بایار نه به همهی ملاکان بلکه به کسانی که متعلق به خاندان های مشهوری بودند اطلاق میشد. در اواسط قرن شانزدهم، ایوان مخوف ضربهی ویژهای به قدرت اشراف و بایارها وارد کرد. در قرن 17م. در زمان پترکبیر آنها به عنوان یک طبقهی خاص با امتیازات اجتماعی و اقتصادی از بین رفتند اما لقب بایار تا قرن هجدهم در میان مردم برای خطاب به ملاکان و درباریان همچنان مورد استفاده قرار میگرفت.\r\n\r\nدرباریان\r\n\r\nدر قرن 18م. در کنار کلمات دیگری که برای اطلاق به افراد نزدیک به دربارکاربرد داشت. (تکرار جمله بالا)\r\n\r\nعالیجناب\r\n\r\nدر قرن 18م. این کلمه توسط افراد طبقات پایینتر جامعه برای خطاب قراردادن طبقات بالاتر استفاده میشد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(16, 10, '10. Вели́кая оте́чественная война́', NULL, '1941-1945', '1324-1320', 'جنگ کبیر میهنی', NULL, 'جنگ اتحاد جماهیرشوروی بر علیه آلمان فاشیست و متحدانش (مجارستان، ایتالیا، رومانی، اسلواکی، کرواسی، فنلاند و ژاپن). بخشی جدا نشدنی از جنگ جهانی دوم (1939-1945) است. از آنجاییکه از نظر زمانی و مکانی مقیاس بالاتری را نسبت به جنگ 1812 در برمی گرفت کلمهی کبیر به این جنگ اطلاق میشود. کلمهی میهنی از آن جهت انتخاب شده است که این جنگ در تاریخ روسیه از مهمترین جنگها بر سر آزادی و استقلال وطن به شمار میرود. جنگ در ساعت 4 بامداد 22 ژوئن 1941( 20 تیر 1320) آغاز شد. در زمان حمله آلمان ارتش عظیمی شامل 5.5 میلیون سرباز، تعداد زیادی تانک، هواپیما و سایرتجهیزات نظامی را در مرز اتحاد جماهیر شوروی سوسیالیستی* متمرکز کرده بود. در آن زمان ارتش سرخ فقط 2.9 میلیون سرباز در مناطق مرزی داشت و تجهیزات جنگی آنها 2 تا 3 برابرکمتراز آلمانها بود. اولین مرحلهی جنگ برای اتحاد جماهیر شوروی با خسارات سنگین ناشی از محاسبات غلط استراتژیک رهبری کشور همراه بود و این نکته ی قابل توجه نیز وجود دارد که بسیاری از فرماندهان با تجربه ارتش سرخ در زمان تصفیهی خونین* دشمن مردم اعلام شده و کشته شده بودند. اما پس از آن شکست، روسها موفق شدند در چندین نبرد از جمله نبرد مسکو، استالینگراد، لنینگراد، کورسک و دیگر حملات جنگی آلمانها را شکست دهند. همزمان با این پیروزیها در جبهه دوم در شمال فرانسه متحدان روسیه (انگلستان و آمریکا) پیروز شدند. جنگ در مرزهای شوروی در سال 1944م. به اتمام رسید. 9 می که مصادف با پیروزی ارتش روسیه بر آلمان نازی در جنگ جهانی دوم است، روز پیروزی* نامیده شده و یکی از بزرگترین جشنهای ملی-میهنی روسیه به شمار میرود. جنگ کبیر میهنی جان 27 میلیون نفر از نظامیان و شهروندان اتحاد جماهیر شوروی را گرفت. خسارت مادی ناشی از این جنگ بیش از یک سوم ثروت ملی کشور بود.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(17, 11, '11. Вели́кий Но́вгород', NULL, NULL, NULL, 'ولیکی نُوگاراد', NULL, 'نُوگاراد از قدیم الایام راه ارتباطی میان روسیه و کشورهای اروپای غربی بود. طبق وقایع نگاری ها در سال 862 م. (241ش.) اسلاوها از روریک* دعوت کردند که فرمانروایی آنها را برعهده بگیرد و این مساوی بود با آغاز سلسلهی روریکویچ* بر سرزمین روسیه (از قرن 9 تا قرن 16م.). در قرن دهم میلادی نُوگاراد تبدیل به یک شهر بزرگ تجاری و صنعتی زمان خود شد و در قرن 12م. موفق به تشکیل جمهوری بایاری (бояр→) شدند. پس از تشکیل این جمهوری قدرت به دست وِچه (مجلس شورای نُوگاراد) افتاد. جمهوری نُوگاراد حدود 300 سال فعالیت کرد. این شهر مهد نخستین تاریخ نگاریهای روسی بوده است که از قرن 11 تا 14م. به جای مانده است. در قرن 15 میلادی ایوان سوم نُوگاراد را به قلمرو مسکو اضافه کرد و این شهر را تبدیل به استان کرد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(18, 12, '12.Восста́ние декабри́стов', NULL, '1825', '1204', '', NULL, 'قیام دکابریستها\r\n\r\nدکابریستها (دسامبریستها) انقلابیونی هستندکه در سال 1825م. (1204ش.) علیه خودکامگی و زندگی ارباب رعیتی قیام کردند. وجه تسمیه این قیام رخ دادن آن در ماه دسامبر (به روسی دکابر) است. دکابریستها اکثرا از طبقات بالای جامعه بودند. آنها با ایدهی ساخت جامعهی دموکراتیک، حذف نظام ارباب رعیتی، برخورداری عموم مردم از حقوق شهروندی، آزادیهای مدنی (آزادی بیان، مطبوعات، مذهب و غیره) قیام کردند. پس از مرگ الکساندر اول مناقشات زیادی بر سر جانشینی وی درگرفت، چرا که الکساندر در وصیتنامه اش نیکلای برادر کوچک خود را به عنوان جانشین معرفی کرده بود ولی درباریان معتقد بودند که کنستانتین برادر دوم وارث تاج و تخت است. این درشرایطی بود که خود کنستانتین نیز علاقه ای به سلطنت نداشت. در نهایت طبق وصیت الکساندر اول نیکلای اول پادشاه شد و این مساله مهر تاییدی شد بر تصمیم شورش افسران ارتش مخالف او. (شورشی که به صورت همزمان در دو شهر سنت پترزبورگ و کییف آغاز شد. البته آنها در واقع به دنبال سلطنت کنستانتین نبودند، بلکه به دنبال رسیدن به حقوق شهروندی و پایان حکومت تزاری بودند). در روز 14 دسامبر 3 هزار سرباز به همراه 30 افسر ارتش در میدان سنات شهرسنت پترزبورگ جمع شدند ولی به دستور نیکلای اول* بر روی آنها آتش گشودند. از سوی دیگر اطلاعات شورشی که قرار بود به صورت همزمان در شهرکییف صورت گیرد، فاش شد و ظرف چند روز رهبران آن دستگیر شدند. در نتیجهی این قیام پنج نفر از رهبران را اعدام کردند و مابقی رهبران و 2.5 هزار سرباز به اردوگاههای کار اجباری سیبری تبعید شدند ضمن اینکه درجه نظامی افسران به سرباز تنزل یافت. همسران دکابریستها که در تاریخ روسیه \"دکابریستکا\" نامیده میشوند نیز به صورت داوطلبانه بههمراه آنها به سیبری عزیمت کردند و مشغول به کار اجباری شدند. دکابریستها در زمان الکساندر دوم مورد عفو قرار گرفتند و آزاد شدند. این واقعه در تاریخ و ادبیات روسیه انعکاس زیادی داشته است. از جمله: \" Арион-آریون\"، \" в сибирь- به سوی سیبری\" اثر پوشکین، \" русские женщины- زنان روسی\" اثر نیکراسوف و...', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(19, 13, 'Восста́ние Пугачёва', NULL, '1773', '1152', 'شورش پوگاچف', NULL, 'یکی از شورش های دهقانی دهه 1770 روسیه بوده است که به رهبری یلمان پوگاچف صورت گرفت. وی قزاقی بود که درکنار رودخانهی دُن درجنوب روسیه بزرگ شده بود. از زمان قتل پتر شوهر کاترین، در سال 1762م. (1114ش.)، شش مرد دیگر مدعی شده بودند که تزار هستند. هرکدام داستانی داشتند که چگونه به طور معجزه آسایی از مرگ نجات پیدا کرده اند. هفتمین نفر یلمان پوگاچف بود که در سپتامبر 1773م. (1152ش.) شورش خود را تنها با 80 نفر شروع کرد، اما به مرور دهقانان، مومنان قدیمی که به دنبال زنده کردن سنتهای خود بودند و غیرروسهایی که سرزمینشان به روسیه اضافه شده بود اما آنها هنوز فرمانروایی مسکو* را نپذیرفته بودند به حمایت از او پرداختند. سربازان پوگاچف دارای سازماندهی ضعیف و فاقد انضباط بودند. آنها در مسیر خود از یک روستا به روستای دیگر حمله می بردند، خانه هارا به آتش می کشیدند، به زنان تجاوز می کردند و مردم را به قتل می رساندند. دهقانان از بی رحمی هایی که او در مقابل اشراف داشت خوشحال بودند، اما امنیت خود را نیز در خطر می دیدند. کاترین سربازانش را برای فرونشاندن این شورش اعزام داشت و در سال 1774م. (1153ش.) موفق به سرکوب قیام پوگاچف شد. وی پس از دستگیری به مسکو* برده شده و به دستورکاترین *گردن زده شد. مرگ پوگاچف به اقدامات دولت برای سرکوب شورش پایان نداد. در میدان اصلی هر روستایی یک سکوی اعدام کارگذاشته شده بود. اعدام، شلاق و تبعید جزای هر گونه فعالیت شورشی بود و بردن نام پوگاچف ممنوع بود. سرکوب این ناآرامی اثربخش واقع شد و در 21 سال آخر سلطنت کاترین، تا هنگام مرگش در سال 1796م. (1175ش.) شورشها بسیار کم شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(20, 14, 'Временно́е прави́тельство', NULL, '1917', '1296-1295', '', NULL, 'دولت موقت\r\n\r\nبالاترین دستگاه قانونگذاری و اجرایی قدرت دولتی در روسیه بین انقلاب های فوریه و اکتبر* 1917. دولت موقت در روزهای انقلاب فوریه در جریان گفتگوی بین دومای دولتی پیشین و کمیتهی اجرایی پتروگراد به وجود آمد. در این جلسه کمیته اجرایی، دولت را در اختیار اعضای قدیمی دومای روسیه گذاشت و این درحالی بود که در حقیقت قدرت در دست کمیتهی اجرایی بود چرا که راه آهن،سربازان، کارگران و ... همه زیر نظر آن فعالیت می کردند. آنها با ارائه انبوهی از اصلاحات، قوانینی را برای درنظرگرفتن حقوق مدنی و شهروندی برای تمام افراد جامعه وضع کردند. اما این تصمیمات برای حل مشکلاتی که روسیه در آن روزها با آن دست به گریبان بود راه حلی نداشت. دولت موقت تمامی تبعیدیان سیاسی را آزاد کرد و این را میتوان یکی از بزرگترین اشتباهات آنها به شمار آورد، چرا که آنها به دنبال سرنگونی دولت موقت بودند. در آن زمان روسیه کماکان در جبهههای جنگ به نفع متحدانش می جنگید و کرنسکی وزارت جنگ را برعهده داشت. اما عملکرد وی نیز چندان بهتر از تزار* نبود و نهایتا به عقب نشینی یکم جولای ختم شد. نهایتا کار دولت موقت با انقلاب اکتبر* و حملهی نیروهای تروتسکی فرمانده ارتش سرخ به نیروهای کرنسکی در کاخ زمستانی به پایان رسید.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(21, 15, '15. Гла́сность', NULL, NULL, NULL, 'گلاسناست', NULL, 'گِلاسناست (آزادی بیان) اصطلاحی است که در زمان میخاییل گُرباچُف* در شوروی مطرح شد. در دوران پرسترُیکا* دولت به مردم و مطبوعات اجازهی انتقاد و آزادی بیان و ایده داد. آنها اجازه داشتند که از سیاستهای استالین* انتقاد کنند و سوء استفاده های رژیم کمونیستی از مردم که در دورههای قبل انجام شده بود را به گوش آنها برسانند. اما این انتقادها و افشاگریها نمیتوانست سیاستهای لنین* و گرباچف* را زیر سوال ببرد، به همین دلیل آنرا به سیاستی نیمه حقیقت تبدیل کرد، که بر اساس آن تنها انحرافها از ایدهی مارکسیست-لنینیسم محکوم میشد. گلاسناست و فعالیت مطبوعات باعث افزایش آگاهی بسیاری از شهروندان شوروی شد، آثار بسیاری از نویسندگان چاپ شد، کنفرانسهای سیاسی در تلوزیون پخش شد، همچنین گلاسناست باعث نفوذ و برجستگی شخصیتهای عمومی لیبرال شد و چند حزب همزمان در شوروی شروع به فعالیت کردند. در سال 1990 م. (1369ش.) بود که برای بازهی کوتاهی گلاسناست جای خود را به آزادی بیان داد، اما پس از مدتی رسانهها نیز وابسته به ساختارهایی شدند که بودجهی آنها را تامین میکردند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(22, 16, '16. Годуно́в, Бори́с Фео́дорович', NULL, '1552-1605', NULL, '', NULL, '[984-931] باریس فئوداراویچ گادونُف\r\n\r\nباریس فئوداراویچ گادونُف تزار و سیاستمدار برجسته روسی که از سال 1598 تا 1605م. بر روسیه حکومت کرد. او در یک خانوادهی ملاک به دنیا آمد. باریس گادونُف پس از مرگ پدرش توسط عمویش بزرگ شد و به عنوان یک نجیب زاده تحصیل کرد اما با کتاب مقدس آشنایی نداشت که در آن زمان این نا آشنایی نشانهی بی سوادی بود. وی به لطف حمایت عمویش به کرملین راه پیدا کرد و به همراه وارثان تزاری در دربار ایوان مخوف رشد کرد. او در سن 18 سالگی توانست تبدیل به سمت مسئول خواب تزار* دست پیدا کند و از زندگی شخصی تزار* مطلع گردد. این درحالی بود که خواهرش نیز با پسر دوم ایوان مخوف ازدواج کرد و خانوادهی گادونف توانسته بود به آرامی از نردبان سلسله مراتبی بالا رود. پس از مرگ ایوان مخوف در سال 1584م. (962ش.) پسرش فئودورکه از قدرت و توان کافی برای حکومت برخوردار نبود، به عنوان تزار انتخاب شد. به این ترتیب در دربار مبارزه شدیدی برای کسب عنوان مشاور اعظم تزارکه با توجه به شرایط قدرت واقعی حکومت را در دست میداشت، درگرفت. باریس گادونوف با استفاده از حیله گری و فریبکاری خود توانست به این سمت دست پیدا کند. در نتیجه، از سال 1585 م. (963ش.) در واقع او برکشور حکومت میکرد. گادونوف از همان زمان برای رسیدن به تاج و تخت پس از مرگ فئودور برنامه ریزی می کرد تنها مانعی که برای رسیدن به این هدف بر سر راه خود می دید، دیمیتری برادر ناتنی فئودور بود که به صورت اسرار آمیزی در سال 1591م.(969ش.) درگذشت. باریس گادونف متهم به مرگ او شد، اما کمیسیون ویژه ایجاد شده نتوانست دخالت وی در مرگ کودک را اثبات کند. در این دوره، فعالیتهای گادونوف با هدف تقویت همه جانبه دولت مداری انجام شد: اولین بار در روسیه اسقف اعظم انتخاب\r\n\r\nشد، ساختوساز شهرها و تاسیسات شهری گسترش یافت. باریس گادونف با پایان دادن به جنگ سه ساله روسیه و سوئد خود را یکتاسیسات شهری گسترش یافت. باریس گادونف با پایان دادن به جنگ سه ساله روسیه و سوئد خود را یک دیپلمات با استعداد در سیاست خارجی نشان داد. در همان زمان شهرهای روسیه که زمانی به تصرف سوئد در آمده بودند، بازگردانده شدند. در ژانویه 1598 م. (976ش.) آخرین تزار* خاندان روریکویچ*، فیودور ایوانوویچ، درگذشت وگادونف خود را تزار* خواند. در اولین گام او تمام تلاش خود را به سمت نزدیک شدن به غرب سوق داد، پزشکان، متخصصان، صنعتگران، دانشمندان،نظامیان و بازرگانان خارجی با دریافت حقوق بالا به دربار راه پیدا کردند و به تدریج فرهنگ اروپایی به روسیه نفوذ کرد. علی رغم تمام جنبههای مثبت حکومت وی، اما دوران دشواری* و قحطی زمان او را نمیتوان نادیده گرفت؛ دورانی که باعث مرگ میلیون ها نفر شهروند روسی شد و کنترل حکومت را از دست تزار* خارج کرد. موقعیت نامطلوب باریس گادونف با وضعیت سلامتی وی پیچیده شد: او که از بیماری سنگ مثانه و میگرن شدید رنج می برد، در آخرین روزهای زندگی خود به کسی اعتماد نداشت و بدگمانی زیادی نسبت به اطرافیان در وجودش شکل گرفته بود. در 13 آوریل 1605 (24 فروردین 984) او دچار سکته مغزی شد که در نهایت باعث مرگ وی گردید. در همان روزکمانداران همسر و پسرگادونف را خفه کردند و دخترش را به صومعه تبعید کردند. خانواده گادونف در صومعه وارسینفسک ، بدون مراسم تشییع جنازه (بسان افرادی که خودکشی کرده اند) دفن شدند.\r\n\r\n(اشاره به دیمیتری دروغین)- زندگی گادونف را پوشکین در نمایشنامه ای روایت کرده است.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(23, 17, '17. Горбачёв, Михаи́л Серге́евич', NULL, '1931', '1310', '', NULL, 'گُرباچُف میخاییل سرگِیویچ\r\n\r\nمیخاییل سرگِیویچ گُرباچُف متولد 2 مارس 1931 (1310 ش.) اولین و آخرین رئیس جمهور اتحاد جماهیر شوروی است. پرسترُیکا* یکی از وقایع دوران ریاست جمهوری وی است. او در خانوادهی دهقان به دنیا آمد و در جنگ جهانی دوم* پدر خود را از دست داد، در دوران تحصیلش هم در مزرعه کار میکرد و هم درس میخواند. میخاییل گرباچف در سن 19 سالگی با دریافت مدال نقرهی تحصیلی بدون کنکور وارد دانشگاه دولتی مسکو شد و در سال 1952م. (1930ش.) به عضویت حزب کمونیست شوروی درآمد. او پس از فارغ التحصیلی از دانشگاه در رشتهی حقوق فعالیت خود را با دادستانی استاوروپل ایالت زادگاهش شروع کرد و پس از آن به سمت دبیر اول حزب منصوب شد. در سال 1978 م. (1356 ش.) به عنوان دبیر کمیتهی مرکزی حزب کمونیست شوروی منصوب شد و در 1980م. (1358ش.) عضو دفتر سیاسی حزب شد. در سال 1985م. (1363ش.) پست دبیرکل کمیتهی مرکزی را دریافت کرد و نهایتا در 1990 (1369ش.) با حفظ سمت به عنوان رئیس جمهور اتحاد جماهیر شوروی* انتخاب شد. از وقایع مهم دوران وی می توان به این موارد اشاره کرد: پرسترُیکا و گلاسناست، انتخاب یلتسین به عنوان دبیر اول حزب در مسکو*، معرفی تعاونیها و برداشته شدن\r\n\r\nمحدودیت های مبادلات ارزی، دستور اجرای تظاهرات روز کارگر 1 می 1986 (1385ش.) در مینسک و کییف* علی رغم آلودگی هسته ای ناشی از فاجعهی چرنوبیل، مخالفت علنی با استقلال لیتوانی، لتونی و استونی و تلاش برای کاهش تشنجها و سرکوب تظاهرات در گرجستان، گردهمایی جوانان در قزاقستان و درگیریهای به وجود آمده در منطقهی قرهباغ. سالهای زندگی و ریاست اولین رئیس جمهور اتحاد جماهیر شوروی با ناکامیهای زیادی همراه بود: محصولات به سرعت از فروشگاهها ناپدید میشدند، سیستم جیره بندی برای انواع مواد غذایی معرفی شد و ابر تورم نتیجه ی این فرایند بود. بدهیهای خارجی دولت گورباچف از 31.1 میلیارد دلار به 70.3 میلیارد دلار رسید. در حوزهی سیاست خارجی او تلاش بسیاری برای برقراری ارتباط با کشورهای غربی داشت و در تلاش برای بهبود روابط با ایالات متحده، تصمیم گرفت هزینههای نظامی را کاهش دهد. در دوران او پیمان ورشو لغو شد و نیروهای روسیه از افغانستان خارج شدند. به گفتهی مورخان همهی این اتفاق ها منجر به تزلزل اتحاد جماهیر شوروی* و پایان جنگ سرد شد و به فروپاشی اولیهی شوروی کمک کرد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(24, 18, '18. Гражда́нская война́', NULL, '1922', '1296', 'جنگ داخلی', NULL, 'جنگ داخلی یا جنگ شهروندی اصطلاحی است که به شورش بلشویکها* علیه دولت موقت* اطلاق میشود. در تاریخ 7 نوامبر 1917 (16 آبان 1296) نیروهای ارتش سرخ بلشویکها* علیه دولت موقت* که درکاخ زمستانی در سنت پترزبوگ مستقر شده بود، شورش کردند و به آنها حملهور شدند. نخست وزیر وقت دولت موقت* الکساندرکِرِنسکی از شهرگریخت و بلشویکها* توانستندکاخ را تسخیر کنند. بروز این جنگ در نهایت به وقوع انقلاب اکتبر* و سرنگونی دولت موقت* انجامید. سپس مجلسی تشکیل شدکه نمایندگان احزاب مختلف از جمله بلشویکها*، منشویکها* و انقلابیون سوسیالیست در آن شرکت داشتند و نهایتا پس از مجادلات طولانی بیانهای مبنی بر عزل دولت و دستگیری\r\n\r\nوزرای آن صادر شد و لنین*به عنوان رهبر رژیم جدید رسما قدرت را در دست گرفت.\r\n\r\nجنگ داخلی (انقلاب شهروندی سال های 1917 -1922، یک مبارزهی مسلحانه برسر قدرت بین نمایندگان طبقات مختلف گروههای اجتماعی امپراتوری روسیه سابق، که پس از به دست گرفتن قدرت توسط بلشویکها در جریان انقلاب اکتبر آغاز شد. قدرتهای خارجی نیز در مبارزات سیاسی داخلی روسیه مداخله کردند. پس از خروج واقعی روسیه از جنگ جهانی اول که توسط بلشویکها انجام شد، نیروهای آلمانی و اتریش-مجارستان در فوریه سال 1918م. بخشهایی از اوکراین، بلاروس، کشورهای بالتیک و جنوب روسیه را اشغال کردند که نهایتا با صلح برست در ماه می سال 1918 م. به پایان رسید. در مارس 1918 م. نیروهای انگلیسی-فراپکو- آمریکایی در مورمانسک فرود آمدند. در آوریل- نیروهای ژاپنی در ولادی واستوک، در ماه می 1918 م. سپاه چک اسلواکی قیام کرد. تا تابستان 1918م. سه چهارم خاک کشور از گروهها و دولتهایی تشکیل شده بود که مخالف بلشویک بودند. در همین زمان بود که دولت شوروی شروع به تشکیل ارتش سرخ کرد. در نیمهی دوم سال 1918م.، ارتش سرخ اولین پیروزیهای خود را در جبههی شرقی به دست آورد و منطقهی ولگا و بخشی از اورال را اشغال کرد. پس از شکست آلمان در جنگ جهانی اول و سقوط سلطنت آلمان در جریان انقلاب نوامبر 1918، دولت شوروی معاهده ی برست- لیتوفسک را لغو کرد و سرزمینهای اوکراین و بلاروس آزاد شدند. با این حال سیاست کمونیست جنگی و نسل کشی قزاقها این فرصت را به مخالفان کمونیست داد که در مناطق مختلف ارتشهای متعددی تشکیل دهند و تهاجم گستردهای را علیه جمهوری شوروی آغاز کنند. با این وجود ارتش سرخ موفق شد که در طول ماه مارس تا می سال 1991 م. نیروهای گارد سفید را شکست دهد و در ماه آپریل تا آگوست سال 1919م. مداخله جویان، نیروهای خود را از جنوب اوکراین، کریمه، باکو و آسیای مرکزی تخلیه کردند. در پایین سال 1919 م. ارتش یودینیچ سرانجام در نزدیکی پتراگراد شکست خورد. در آغاز سال 1920 م. شمال و سواحل دریای خزر اشغال شد. در سال 1921-1922 م. قیام های ضد بلشویکی در کرونشتات، تامبووشچینا، در تعدادی از مناطق اوکراین سرکوب شد.\r\n\r\nمراکز مداخله جویان و گارد سفید در آسیای مرکزی و خاوردور از بین رفت. و در نهایت می توان گفت که ارتش سرخ یعنی بلشویکها پیروز این میدان شدند و توانستند بر دشمنان داخلی و خارجی فائق آیند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(25, 19, '19. Грибое́дов, Алекса́ндр Серге́евич', NULL, '1790-1979', NULL, '', NULL, '[1207-1168] الکساندر سرگیویچ گریبایدُف\r\n\r\nالکساندر سرگیویچ گریبایدُف شاعر، موسیقی دان، نمایشنامه نویس و دیپلمات درخشان روسی است. او 4 ژانویه 1790 (طبق برخی منابع ، 1795) در خانواده یک سرگرد بازنشسته در مسکو متولد شد. زندگینامه وی پر از راز و رمز است و حتی تاریخ دقیق تولد او نیز مشخص نیست. پدر وی فردی بیسواد بود و بچهها توسط مادرشان که یک پیانیست مشهور بود، بزرگ شدند.گریبایدف در دوران کودکی به لطف مادرش تحصیلات خوبی در خانه دریافت کرد و چندین زبان خارجی میدانست. او در سال 1802 م. (1180ش.) وارد مدرسه شبانه روزی دانشگاه مسکو* شد و به دلیل موفقیتهای فراوان تحصیلی جوایز فراوانی را دریافت کرد. در دوران دانشجویی به ادبیات روی آورد و همیشه در جلسات ادبی شرکت میکرد. در همان زمان اولین آثارگریبایدف نوشته شد. در سال 1812 م. (1190ش.) با شروع جنگ میهنی، زندگی گریبایدف بسیار تغییر کرد. او به عضویت هنگ کنت سالتیکُف درآمد اما نتوانست در جنگها شرکت کند و بازنشسته شد. در سال 1817م. (1195ش.) به خدمت کالج امور خارجه ایالت سن پترزبورگ* درآمد. علاقه به ادبیات و تئاتر، گریبایدف را به بسیاری از افراد مشهور نزدیک کرد. فتنهها و شایعات مربوط به جامعه اشرافی این دوره از زندگی وی را تیره و تار کرد. وضعیت متزلزل مالی نویسنده را مجبور به ترک خدمت کرد. از سال 1818 م. (1196ش.) الکساندرسرگییویچ گریبایدف به عنوان منشی(دبیر) سفارت ایران انتخاب شد و همزمان زبانها و ادبیات مربوط به فرهنگ شرق را مطالعه میکرد. وی به عنوان یکی از اعضای اعزامی به ایران در سال 1819م.(1197ش.) به خدمت در تبریز ادامه داد. برای مذاکرات موفق با ایرانیان (وی مسئول تدوین قرارداد ترکمنچای بود)، که در نتیجه آنها موفق شدند سربازان اسیر روسی را آزاد کنند، پاداشی به او اهدا شد. دیپلمات بودن مانع از نویسندگی او نمی شد، در همین زمان بود که اولین صفحات کمدی جاودانه \"وای از عقل\" نوشته شد. وی به دلیل مشارکت در قیام دکابریستها به شش ماه زندان محکوم شد. شکست قیام دکابریستها و سرنوشت غم انگیز دوستان تاثیر مخربی بر روحیهی گریبایدف گذاشت. او مرگ خود را پیش بینی کرده و دائماً در مورد آن صحبت میکرد. او برای بار دوم در سال 1829م.(1207ش.) به عنوان وزیرمختارروسیه در ایران انتخاب شد. اقدامات جنجال برانگیز او مخصوصا فشارها برای آزاد کردن زنهای گرجی که حال مسلمان شده بودند و در ایران ازدواج کرده بودند و فشارهایی در راستای گرفتن غرامت جنگی از ایران که خارج از توان دولت فتحعلی شاه بود خشم برخی از مردم را برانگیخت و همین مسئله باعث قتل او در تاریخ 30 ژانویه 1829م. شد. در نتیجهی این قتل دولت فتحعلی شاه برای جلوگیری از جنگ بین دو کشور غرامات و هدایای فراوانی را به دولت روسیه هدیه داد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(26, 20, '13. Гюлиста́нский ми́рный догово́р', NULL, '1801', '1179', '', NULL, 'عهدنامه گلستان\r\n\r\nالحاق گرجستان به روسیه در سال 1801 م. (1179ش.) و گسترش نفوذ روسیه در قفقاز باعث تشدید روابط بین روسیه و ایران شد. ایران با تکیه بر حمایت انگلستان و فرانسه، که به دنبال تقویت نفوذ خود در شرق بودند و با تکیه بر این واقعیت که نیروهای روسیه درگیر مبارزه با فرانسه هستند، در سال 1804م. (1182ش.) جنگی را علیه روسیه آغاز کرد. علیرغم این واقعیت که ایران از انگلستان و فرانسه یارانه های پولی و سلاح های زیادی دریافت کرد، روسیه پیروز جنگ 1813-1804م. بود. در 12 اکتبر 1813 در روستای گلستان (قره باغ) پیمان صلح گلستان بین روسیه و ایران امضا شد. این پیمان به امضای فرمانده کل نیروهای روسیه در قفقاز و گرجستان ، ژنرال راتیشف و میرزا عبدالحسن خان مشاور امور سری دربار ایران رسید.\r\n\r\nمفاد عهدنامه گلستان\r\n\r\nپادشاه ایران ضمن ابراز دوستی با امپراتور روسیه تمامی ولایات قره باغ، گنجه، شکی، شیروان، خانات شکی و شیروان، قبه، دربند و ماکو، داغستان، باکو، ایالات های شرقی گرجستان یعنی کاختی و کارتلی و هرجا از منطقه طالش که در تصرف دولت روسیه است به این کشور واگذار کرد.\r\n\r\nتردد کشتیهای تجاری و جنگی روسیه بر روی دریای خزر به طور کامل آزاد شد و هیچ کشوری (آن سال ها عملا کشوری به جز ایران و روسیه در حاشیه خزر وجود نداشت!) حق داشتن کشتی جنگی به جز روسیه در این دریاچه نداشت؛\r\n\r\nتمامی اسرای دو طرف صرف نظر از مذهبشان و یا حتی فراری بودنشان میبایست به کشور خود بازگردند.\r\n\r\nتجار روس از پرداخت تمامی عواید گمرکی مربوط به صادرات و واردات اجناس به ایران معاف شدند (دریافت حقوق گمرکی از تجار خارجی از زمان شاه تهماسب صفوی برقرار شده بود و بیشتر این درآمد صرف نیروهای نظامی و ارتش ایران می شد)؛\r\n\r\nدولت روسیه تعهد کرد از سلطنت عباس میرزا و فرزندانش در ایران حمایت کند (این ماده از معاهده گلستان زمینه ساز نفوذ وحشتناک و تمام کمال روسیه در سالهای باقی مانده سلسله قاجار در ایران شد؛', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(27, 21, '21. Гянджи́нский догово́р', NULL, '1735', '1113', 'عهدنامه گنجه', NULL, 'این عهدنامه در تاریخ 10 مارس 1735( 19 اسفند 1113) در شهر گنجه بین ایران و روسیه امضا شده است. در آن زمان روسیه خود را برای جنگ با ترکیه آماده میکرد و علاقه مند به اتحاد با ایران بود. به همین دلیل دو استان دربند و باکو را که در دوره ی پترکبیر* تصرف کرده بود، به ایران پس داد و در جنگ با دولت عثمانی تبدیل به متحد ایران گردید.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(28, 22, '22. Де́нь побе́ды', NULL, NULL, NULL, 'روز پیروزی', NULL, 'جشن ملی که در روز 9 می برگزار می شود و در گفتار روزمره ی روس ها به \"9 می\" معروف است. این جشن در 8 می 1945 پایه گذاری شد، روز تسلیم آلمان نازی و پایان جنگ کبیر میهنی*. از آن زمان 9 می یکی از محبوب ترین جشن ها در روسیه، اکراین و بلاروس محسوب میشود. در فرهنگ روسیه این روز را روز زنده کردن یاد قهرمانانی که به خاطر آزادی و استقلال سرزمین مادری جنگیدند می دانند. مراسم با شکوه روز پیروزی با راهپیمایی صبحگاهی به سمت یادبودهای شهدا و سربازان گمنام کشته شده توسط آلمانی و تقدیم گل و تاج گل آغاز می شود. افرادی که در جنگ حضور داشتند، در این مکانها جمع میشوند. بسیاری از آنها با لباس نظامی قدیمی و با نشان و مدال روی سینه خود می آیند و فرزندان و نوههای خود را به همراه می آورند. روز 9 می در بیشتر مواقع یک روز بهاری گرم است و همین موضوع باعث می شود اکثر مردم از خانه هایشان بیرون بیایند و در خیابان های آذین بسته شده پیاده روی کنند و در جشن های خیابانی شرکت کنند و ترانه های ملی-میهنی بخوانند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(29, 23, 'Екатери́на II Алексе́евна (Вели́кая)', NULL, '1729-1796', NULL, '', NULL, '[1175-1108] کاترین دوم الکسِیونا (کبیر)\r\n\r\nکاترین کبیر یکی از شهبانوهای بزرگ و مشهور روسیه است. او که دختر یک نظامی آلمانی درباری بود در سن 15 سالگی به روسیه آورده و به عنوان همسر پتر سوم ولیعهد پترکبیر انتخاب شد. کاترین به سرعت زبان روسی را آموخت و با رسم و رسوم روسها آشنا شد. او به واسطهی علاقه زیاد به مطالعه به زبان های مختلف، دانش گسترده ای به دست آورد. در سال 1762 م. (1141 ش.) درباریان ناراضی از حکومت پتر سوم کودتا کردند، و با کشته شدن وی، کاترین بر تخت نشست. کاترین اصلاحاتی که پترکبیر آغاز کرده بود را ادامه داد و دگرگونیهای فراوانی را در روسیه به وجود آورد. در زمان سلطنت کاترین، قلمرو روسیه در غرب و جنوب به طور قابل توجهی افزایش یافت وکریمه و کل اوکراین به روسیه اضافه شدند. سه دشمن اصلی امپراتوری - ترکیه ، سوئد و لهستان - توسط ارتش و نیروی دریایی روسیه شکست خوردند. او اهمیت زیادی برای تحصیل و با سواد شدن جامعه قائل بود و عقیده داشت که برای جلوگیری از جرم و جنایت باید روشنگری در بین مردم گسترش یابد و مطمئن ترین راه برای بهتر شدن مردم تربیت صحیح کودکان است. در زمان کاترین مدارس جدیدی افتتاح شد، کارخانهها و کارگاه های جدید شروع به کار کردند، از متخصصان حوزه های مختلف دانش و صنایع دستی برای کار در روسیه دعوت شد.کاترین از نظر زندگی شخصی بی عیب و نقص نبود، اما او در اطراف خود افراد با استعدادی را جمع کرده بود،که کارهای مفید زیادی برای روسیه انجام داده بودند.کاترین در زمان به قدرت رسیدن وضعیت روسیه را اینگونه ارزیابی کرد: وضعیت مالی رو به وخامت است، ارتش 3 ماه حقوق نگرفته است و وزارت جنگ غرق در بدهی است ، تجارت رو به افول است زیرا بسیاری ازشاخههای آن به صورت انحصاری واگذار شده است، در اقتصاد ایالتی نظام درستی وجود ندارد، مبلغان مذهبی از اینکه زمینهایشان را گرفتهاند، ناراضیاند و قوانین تنها درصورتی اجرا میشوند که به نفع افراد مهم باشند.(دکترگلکار: قابل حذف)\r\n\r\nاو اهداف خود را به شرح ذیل تنظیم کرد:1) آموزش افراد جامعه؛ 2) ایجاد نظم در ایالتها و لزوم اجرای قوانین و مقررات یکسان؛ 3) تشکیل نیروی پلیس خوب و دقیق در ایالتها؛ 4) توسعهی دولت و شکوفایی بخشهای مختلف؛ 5) ایجاد دولتی که در انجام امور داخلی خود سختگیر و در عین حال برای کشورهای همسایه قابل احترام است.\r\n\r\nروسیه در طی 34 سال سلطنت کاترین دوران طلایی را گذراند و به شرایط ایده آل رسید. از جمله مهمترین دستاوردهای این دوران میتوان به موارد زیر اشاره کرد: 1) تقویت امپراتوری روسیه (به گفتهی هم عصران، امپراتوری روسیه به چنان نفوذ و قدرتی دست یافت که بدون اجازه آن در اروپا، حتی یک توپ نیز شلیک نمیشد)؛ 2) دو برابر شدن جمعیت این کشور (تقریباً از 19 به 36 میلیون نفر)؛ 3) ساخت 144شهر ؛ 3) چهاربرابرشدن خزانه داری دولت؛ 4) فراهم شدن امکان صادرات نان برای اولین بار؛ 5) چهار برابر شدن قلمرو روسیه با فتح کل ساحل دریای سیاه و الحاق داوطلبانهی اوستیا؛ 6) ساخت و توسعهی مدارس؛ 7) آغاز توسعه آموزش زنان و 8) تبدیل آکادمی علوم روسیه به یکی از برجسته ترین آکادمی های اروپا. اما زندگی سرف ها کماکان در زمان کاترین دچار مشکل بود. کاترین اشراف را بخاطر کشیدن کار بیش از حد از سرفهایشان که از عوامل اصلی شورشهای دهقانی بود، مورد انتقاد قرار میداد. ملکه در 6 نوامبر 1796 بر اثر سکته مغزی درگذشت. مقبرهی وی درکلیسای قلعهی پتروپاول شهر سنت پترزبورگ *واقع شده است. درگذشت وی با پایان عصر اصلاحات همراه بود و پس از آن برای شصت سال، حاکمان روسیه بیشتر به حفظ سنتها متعهد ماندند تا رویارویی با مشکلاتی که کشور را فقیر نگه می داشت.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(30, 24, 'Екатери́на Пе́рвая', NULL, '1684-1727', NULL, '[ 1163-1103 [ کاترین اول', NULL, 'کاترین اول امپراتیس روسیه پس از پترکبیر∗ بود. سرنوشت کاترین اول مانند داستانها و افسانهها درهاله ای از ابهام است، طوری که حتی به صورت قطعی نمیتوان گفت که فامیلی او چیست. تاریخ دانان میگویند که نام او مارتا اسکاورنسکایا یا وسلٌفسکایا بوده است. برخی میگویند او از خانواده ی بایارها بوده، و عده ای دیگر اورا به خانواده سرف ها نسبت میدهند. اما آنچه که مشخص است، خانواده کاترین از طاعون مرده اند و او در حالی که 5 سال داشت در خانه ای تنها درحال مردن از فرط گرسنگی بوده است که فردی مقدس (کشیش) وارد خانه میشود اورا میبیند و به خانه می برد، او به عنوان خدمتکار در خانهی آنها مشغول بود، تا اینکه پسر کشیش عاشق او میشودو خانواده ی او که با این وصلت مخالف بودند، اورا با یک افسر سوئدی به نام یوهان راب نامزد کردند. به زودی جنگ سوئد و روسیه شروع شد، همسر وی به جبهه جنگ سوئد رفت و مارتا اسیر شد.روزی یکی از اطرافیان پتر∗ اورا میبیند از او خوشش میآید و به دربار می آورد. روزی پتر مارتا را که همسر آشپز دربار بود را پتر میبیند و عاشق او میشود، وی درحالیکه آشپزبود دوفرزند از پتر داشت. پتر بسیار عاشق او بود و بارها در موقعیتهای مختلف درایت او به روسیه کمک کرده بود. پتر اورا یکاترینا نامید. او وپتر 9 فرزند داشتند که دو تن از آنها از امراض کودکی جان سالم بهدر برده و زنده ماندند: آنا و الیزابت. پس از مرگ پتر از سال 1725-1727م. او بر روسیه سلطنت کرد و پس از او نوه ی پتر، پتر دوم پادشاه شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(31, 25, '25. Ермо́лов, Алексе́й Петро́вич', NULL, '1777-1861', NULL, '', NULL, '[1240-1156] آلکسی پترُویچ یرملُف\r\n\r\nیرملف فرماندهی روسی در 4 ژوئن 1777 در مسکو* متولد شد. او از خانواده ی اشراف بود و دوران کودکی اش را با سرسختی های پدر که سعی می کرد عشق به وطن و وطن پرستی را در او بپروراند، پشت سرگذاشته بود به همین دلیل او از هفت سالگی حرفه ی نظامی گری را انتخاب کرد. او درطول تحصیل توانایی فوق العاده ای از خود نشان داد و در 17سالگی در اولین نبرد شرکت کرد. با وجود عناوین افتخاری و افتخاراتی که وی در جنگهای مختلف کسب کرده بود، اما پس از آنکه تزار* پاول اول*به سلطنت رسید، او را از خدمت اخراج و تبعید کرد. اما تزار الکساندر اول* او را از تبعید آزاد کرد و به سِمَت خود بازگرداند. وی در آن زمان مسئول توپخانه بود و نقش بسیار مهمی در دفاع از روسیه به هنگام حملهی ناپلئون به روسیه ایفا کرد. در جنگ میهنی 1812م. (1191ش.) * و نبرد بارادینو* نیز درخشید و سعی کرد لطف بزرگ امپراتور را جبران کند و لطف و وفاداری خود را نشان دهد. در سال 1816 م. (1195ش.) یرملُف به فرمانداری کل قفقاز گماشته شد. یرملف در موقعیتی این مسئولیت را برعهده گرفت که ضعف نظامی و سیاسی دولت قاجاریه شاه و نایب السلطنه را به وجود قبول مصالحه وا داشته بود و بنابراین فرصت بیشتری برای تحقق برنامه خود یعنی اضافه کردن مناطق قفقاز جنوبی به روسیه داشت. از نظر تزار الکساندراول، یرملف گزینهی مناسبی برای اداره متصرفات قفقازی پس از مصالحه با ایران و تثبیت قدرت روسیه در آن سرزمین ها بود. وی فعالیت های زیادی برای روسی سازی ایالات الحاقی به روسیه انجام داد. او شورایی از سردمداران و افراد سرشناس هر منطقه تشکیل داد و آنها را «بیگ» و « آقا» خواند و با استفاده از شناختی که آنها نسبت به منطقه و آداب و رسوم مردم داشتند توانست نظام اداری، سیاسی و اقتصادی جدیدی در منطقهی قفقاز ایجاد کند و فرهنگ و شرایط آنها را به روسیه که حال خود را یک کشور توسعه یافته اروپایی می دانست نزدیک کند. وی در سال 1827 م.(1205ش.) به روسیه فراخوانده شد، چرا که امپراتور نیکلای اول* در قفقاز از او حمایت نمیکرد. وی برای مدت طولانی پست و مقام های عالی را دریافت کرد و در طول جنگ کریمه نیز ژنرال 76 ساله موقعیت افتخاری فرماندهی شبه نظامیان را برعهده داشت. ژنرال یرملوف در تمام جنگهایی که در طول عمرش در روسیه اتفاق افتاد به عنوان فرماندهای شجاع و سختگیر وگاهی حتی بی رحم جنگید. الکسی پتروویچ یرملوف در 11 آوریل 1861 درگذشت و طبق وصیت خود درشهر آریول روسیه به خاک سپرده شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(32, 26, '26. Ива́н Гро́зный', NULL, '1530-1584', '909-963', 'ایوان مخوف', NULL, 'تزار روسی ایوان چهارم (ایوان واسیلویچ) در 25 اوت سال 1530م. متولد شد. وی در 3 سالگی پس از فوت پدر به سلطنت نشست و مادرش یلناگلینسکایا نایب السلطنه ی او شد. ایوان از 17 سالگی خود سلطنت را به دست گرفت اما مشارکت مستقیم و مستقل وی در امور از سال 1549 م. (927ش.) آغازشد. ایوان برای مقابله با اشراف و درباریانی که در کودکی بدترین رفتارها را با او داشتند و حفظ حکومت خود دست به مبارزهی جدی علیه آنها کرد و هرگونه مخالفت از سوی آنها مساوی با مصادره زمین ها، تبعید و یا اعدام بود. درسال های سلطنت ایوان چهارم خانهای کازان و استراخان متحد مسکو شدند و به افتخار این اتحاد وی دستور ساخت حرم واسیلی مقدس را در میدان سرخ شهر مسکو داد. در زمان زمامداری ایوان روابط تجاری مستقیم با انگلستان شکل گرفت. ایوان در بین مردمان زمان خود فردی با سواد و با ذوق ادبی فراوان بود که نقش مهمی در توسعه صنعت چاپ داشت. وی در میان مردم لقب مخوف –گروزنی- را گرفت اما شخصیت او در میان ترانه های فولکلور از سوی مردم عادی شخصیتی مثبت است چرا که\r\n\r\nجنگ و خشم ایوان بیشتر بر سر اشراف و درباریان بود و این باعث می شد مردم وی را حافظ جان و حق خویش بدانند. سوءظن فراوان وی نسبت به اطرافیان که گمان می کرد درصدد تسخیر جایگاه وی هستند تا جایی پیش رفت که پسرخود را به قتل رساند. ایوان در سال 1584 م. درگذشت و در شهر آرخانگِلسک به خاک سپرده شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(33, 27, 'Импера́тор', NULL, NULL, NULL, 'امپراتور (شاهنشاه)', NULL, 'این اصطلاح نخستین بار در روم باستان برای اطلاق به افراد دارای قدرت برترنظامی، قضایی، اداری استفاده میشد. در معنای معاصر برای اشاره به فردی که در راس حکومتهای فرد محور قرار دارد مورد استفاده قرار میگیرد. در برخی منابع فارسی وجه تمایز معنایی امپراتور در مقایسه با کلمات مترادف (تزار، پادشاه، شاه)، حکومت وی برچندین ایالت یا کشور ذکر شده است که از این نظر میتواند با کلمه ی شاهنشاه در زبان فارسی معادل در نظر گرفته شود.\r\n\r\nاز سال 1721 با اعلام روسیه به عنوان امپراتوری توسط پترکبیر، از کلمهی امپراتور درکنار تزار برای اشاره به فرد اول حکومت استفاده میشد.\r\n\r\nСр. ца́рь, мона́рх, коро́ль\r\n\r\n28.Императрица\r\n\r\nامپراتور زن ، شهبانو\r\n\r\nدرتاریخ روسیه تزاری چهار امپراتور زن حکومت کردند که عبارتند از: کاترین اول*، آنا ایوانُونا، الیزابت پترُونا، کاترین کبیر*.\r\n\r\n2) همسر شاه ، شهبانو', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(34, 28, '29.Исмаил Бейк', NULL, NULL, NULL, 'اسماعیل بیگ', NULL, 'اسماعیل بیگ اعتماد الدوله سفیر روسیه در دربار شاه تهماسب دوم بود. در زمان زمامداری شاه تهماسب دوم دولت صفوی شرایط نامساعدی داشت، حملهی محمود افغان به اصفهان از یک سو و دستور پترکبیر* برای حمله به قفقاز از سوی دیگر، باعث شد که شاه تهماسب احساس خطر کرده و اسماعیل بیگ را به عنوان سفیر خود به روسیه بفرستد. هدف تهماسب از درخواست این مذاکرات، ایجاد اتحاد بین دولت روسیه و ایران در برابر نیروهای شورشی افغان بود. این سفر نهایتا به امضای عهدنامهی سنت پترزبورگ بین دولت روسیه و اسماعیل بیگ بود انجامید که بدون توجه به دستورات شاه تهماسب تدوین و امضا شده بود. شاه تهماسب عهدنامه را به رسمیت نشناخت و نهایتا اسماعیل بیگ پس از بازگشت به ایران دستگیر و تبعید شد', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(35, 29, '30. Ки́ев', NULL, NULL, NULL, 'کییف', NULL, 'در زمان های قدیم مرکز اسلاو شرقی و پایتخت قدرتمند روس کیفی بود. صحبت در مورد کییف در آسیا و اروپا بر سر زبان ها بود. در آثار مکتوب تاریخی «داستان زمانهای کهن» ( по́весть временны́х лет ) و «کلامی در باب لشکرکشی ایگور» сло́во о полку́ И́гореве در مورد این شهر سخن به میان آمده است. بر اساس افسانه ها در پایان قرن پنجم میلادی 3 برادر به نام های کی، شِک و خاریف و خواهرشان لیبد در ساحل رود دنِپر شهری را بنا کردند و به احترام برادر بزرگترشان شهر را کییف نامیدند. قبایل اسلاو شرقی \"درولیان، پالیان، اولیچی، لیپوریان\" در اطراف کییف گرد هم آمدند. در سال 882م. (261ش.) فرمانروای نُوگاراد آلِگ، کییف را تسخیر کرد و آن را پایتخت روس باستان (مهد سه گروه نژاد اسلاو- روسها، اوکراینیها و بلاروسها) نامید. به مرور کییف مرکز بزرگ سیاسی قبایل اسلاو شرقی شد. این قبایل به زبان روسی باستان (اسلاو شرقی که بعدها سه زبان امروزی روسی، اوکراینی و بلاروسی از آن به وجود آمدند) سخن میگفتند. در سال 988 م. با مسیحی شدن روس باستان* (انتخاب مسیحیت به عنوان دین رسمی با تصمیم ولادیمیر مقدس*) روابط سیاسی، فرهنگی با امپراتوری بیزانس، بلغارستان و دیگر دولتهای اروپایی و خاورمیانه بهبود یافت. در قرن 11م. کییف یکی از مشهورترین مراکز تمدن در دنیای مسیحیت شد، شهر بیش از 150 هزار نفر جمعیت داشت و حدود 400 کلیسا درآن بنا شده بود. یکپارچگی دولت کییف پس از مرگ ولادیمیر ماناماخ* در سال 1125 م. از بین رفت و در این سرزمین چند خاننشین به وجود آمد که به تنهایی نمی توانستند در برابر تهاجم بیگانگان مقاومت کنند. خان باتی، از خانهای تاتار، از این موقعیت استفاده کرد . در سال 1240م. (619ش.) کییف نابود و خالی از سکنه شد. این مساله حدود 100 سال کییف را از پیشرفت باز داشت. به همین دلیل در مورد این شهر در انتهای سده 13 م. اطلاعات خیلی کمی برجای مانده است. این شهر در سال 1362 م. (740 ش.) به تصرف ارتش بزرگ لیتوانی در آمد. در انتهای قرن 16 میلادی – قیام مردم اوکراین علیه اشغالگران آغاز شد. در سال 1648م. ارتش کییف به رهبری باگدان خمِلنیتسکی وارد عمل شد و به زودی بخش بزرگی از اوکراین و کییف آزاد شد. باگدان مجبور بود که همزمان در چند جبهه بجنگد. با لیتوانی و لهستان، با خان کریمه و سلطان ترکیه. او برای کمک نظامی پیش شاه مسکو رفت و در سال 1654 م. (1033ش.) در شهر پریاسلاو اتحاد مسکو و اوکراین امضا شد و کییف تبدیل به بخشی از امپراتوری روسیه شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25');
INSERT INTO `historical_terms` (`id`, `sort_index`, `headword_ru`, `stress`, `date_gregorian`, `date_solar`, `equivalent_fa`, `qr_code`, `interpretation`, `short`, `definition`, `history`, `image`, `created_at`) VALUES
(36, 30, 'Кня́зь', NULL, NULL, NULL, 'حاکم، رئیس قبیله، شاهزاده', NULL, 'این عنوان در متون فارسی معمولا با اصطلاح شاهزاده معادل قرار داده شده است، اما مطالعه متون روسی نشان دهنده ی چندمعنایی بودن آن برای اطلاق به مفاهیم زیر است:\r\n\r\nرئیس قبیله\r\n\r\nمقامی که عنصر ضروری و جدایی ناپذیر سیستم اجتماعی روسیه باستان بود. این عنوان بارها در نوشته های تاریخی روسیه باستان برای اشاره به رهبران قبایل مختلف مانند درولیان و ویاتیچ به چشم میخورد.\r\n\r\nاولین افرادی که به عنوان رهبر قبیله از آنها یاد می شود ( مانند رهبران قبیله کییف به ویژه آلِگ ، ایگور ، سویتاسلاو) رهبری محدودهی مکانی خاصی را بر عهده نداشتند. آنها فاتحان دورهگردی بودندکه بیشتر به دنبال یافتن سرزمین های جدید برای غارت و دستیابی به اموال بودند تا گسترش قلمرو خود.\r\n\r\nحاکم\r\n\r\nولادیمیر مقدس اولین حاکمی است که در یک محدوده ی مکانی مشخص (کییف) مستقر میشود. همزمان با او یاروسلاو را میتوان نخستین حاکم با ویژگی تمایل به حفظ یک ناحیه مشخص دانست. مناطق جداگانه ای که بخشی ازقلمرو حکومتی ولادیمیر و یاروسلاو بودند ، ارتباط کمی با یکدیگر داشتند و حاکمان پسران خود را به عنوان نائب حاکم به سرزمین های تحت حکومت خود میفرستادند. با مرگ یاروسلاو، وحدت ظاهری سرزمین روسیه از بین می رود و پسران وی فرمانروایان مستقل مناطق خود می شوند. در این بین حاکم کییف که لقب حاکم اعظم را به خود اختصاص داده بود، در میان سایر حاکمان از جایگاه والاتری برخوردار بود. نقشهای اصلی حاکمان در روسیه باستان عبارتند از: قانون گذاری، فرماندهی جنگ و دفاع از سرزمین خود (که مهمترین مسئولیت وی به شمار میرفت). برای دفاع از سرزمین های تحت حکومت، حاکمان در کنار خود یک فرمانده نظامی که کاملا تحت فرمان وی بود و یک نماینده مردمی که وظیفه اجرای فرامین مجلس وچه (شورای مردمی در روسیه باستان) را برعهده داشت، در نظر میگرفتند. علاوه بر این حاکمان وظایف انجام امور قضایی را نیز به طور مستقیم یا از طریق نیابتی برعهده داشتند. حاکمان در ازای انجام وظایف خود بخشی از خراج ، درآمد دادگاه ها و دادوستد های تجاری را دریافت میکردند. مالکیت خصوصی بخشی از سرزمین و دریافت بخشی از غنایم جنگی نیز از دیگر امتیازات آنها به شمار میرفت. در عین حال تامین مالی مشاوران و نیروهای نظامی از وظایف آنها بود. حاکمان در همه مناطق قدرت یکسانی نداشتند. در گالیچ قدرت حاکمان به شدت توسط طبقات بالایی و در پولوتسک، اسمولنسک ،نُوگاراد و پسکوف توسط مجلس وچه محدود میشد، که گاها حتی به برکناری آنها نیز ختم میشد. یوغ تاتار *، در میان دلایل دیگر ، به افزایش قدرت و\r\n\r\nبرجسته شدن جایگاه حاکم مسکو در میان دیگر حاکمان کمک کرد. رفته رفته همهی حاکمان به حاکم مسکو پیوستند، جایگاه خود را از دست دادند و به درجه ی بایارها تنزل یافتند.\r\n\r\nشاهزاده\r\n\r\nعنوانی که به وارثان حاکمان و یا به افرادی که در دوره ی حکومت تزاری شایسته دریافت این عنوان شناخته می شدند، اطلاق می گردید.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(37, 31, '32.Короле́ва', NULL, NULL, NULL, 'ملکه', NULL, '', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(38, 32, '33.Коро́ль', NULL, NULL, NULL, 'شاه', NULL, 'یکی از عناوینی که به سردمدار حکومتهای فرد محور اطلاق میشود. این اصطلاح معمولا برای اشاره به رهبر یک حکومت سلطنتی مورد استفاده قرار میگیرد.\r\n\r\nСр. император, монарх, царь', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(39, 33, '34.Креще́ние Ру́си', NULL, '988', '388', 'مسیحی شدن روس باستان', NULL, 'واقعهی انتخاب مسیحیت به عنوان دین رسمی روسیه. هنگامیکه شاهزاده ولادیمیر مقدس به سلطنت رسید دستور داد که معبدی از مهمترین خدایان بت پرستی را درکییف بسازند. اما پس از مدتی احساس کرد که کشور نیاز به یک خدای واحد دارد که قبایل مختلف را تبدیل به یک ملت متحد کند.کشورهای اطراف روسیه خدایان متفاوتی را میپرستیدند. مسلمانان الله را، یهودیان یهوه و مسیحیان خدای مسیحی را. با اینکه هرکدام خداوند یکتا را میپرستیدند اما هر یک قوانین و آداب خاص خود را داشتند، به همین دلیل انتخاب آسان نبود. شاهزاده ولادیمیر در سال 986م. (388ش.) سفیرانی را از بلغارستان، رم، ایران و یونان دعوت کرد که نمایندگان ادیان اسلام، مسیحیت-غربی، یهودیت و مسیحیت-شرقی بودند. یک سال پس از آن نمایندگان خود را برای بررسی ادیان به کشورهای مختلف فرستاد و از میان آنها شیفتهی روایت نمایندگان بیزانس از مسیحیت شرقی شد و مسیحیت ارتدکس را بهعنوان دین رسمی سرزمینهای تحت حاکمیت خود انتخاب کرد. بدین ترتیب روسها پرستش خدایان طبیعی را کنارگذاشته و به مسیحیت گرویدند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(40, 34, '35.Кулаки́ (крестья́нин)', NULL, NULL, NULL, 'کولاکها', NULL, 'کشاورزان به نسبت مرفهی که در دوران حکومت استولپین نخست وزیر معروف زمان سلطنت تزار نیکالای دوم* صاحب زمین شده بودند و طبقه جدیدی را در میان دهقانان روسی تشکیل میدادند. در سال 1917 م. (1296ش.)که رژیم تزاری سرنگون شد پانزده درصد کشاورزان روسیه کولاک بودند و بقیه صاحب زمین های زراعی و یا کارگر کشاورزی بودند ولی نیمی از محصولات زراعی روسیه بهوسیلهی کولاکها تامین میشد. بعد از پیروزی انقلاب بلشویکی* و در نخستین سالهای حکومت لنین* کولاکها تحت فشار قرار گرفتند و محصولات اضافی آنها ضبط و مصادره شد. به همین جهت کولاکها از فعالیت خود کاستند و مقاومت آنها در برابر بلشویکها باعث بروز قحطی شد و درنتیجه تغییر سیاست لنین و اعلام سیاست نوین اقتصادی گردید. سیاست جدید اقتصادی که وصول مالیات یا خرید محصولات کشاورزی از کولاکها را جانشین ضبط و مصادرهی محصولات اضافی آنها نموده بودند موجب تجدید حیات کولاکها و افزایش تولیدات کشاورزی روسیه شد، به طوریکه در سال 1927م. (1306ش.) یعنی در آخرین سال اجرای سیاست نوین اقتصادی تولید محصول غله در شوروی به حداکثر خود رسید، ولی با زمزمهی اشتراکی کردن کشاورزی و ضبط اراضی، حتی قبل از اجرای نخستین برنامهی پنج ساله اقتصادی این تولیدات به سرعت کاهش یافتند. به واسطهی این تغییرات کولاکها محصولات اضافی خود را احتکار کردند و از فروش آنها به دولت خودداری نمودند. مقاومت کولاکها موجب خشم استالین و شدت عمل در اجرای طرح اشتراکی کردن کشاورزی شد و این طرح که قرار بود در طول برنامهی پنج ساله و به تدریج عملی شود به زور و اجبار در دوسال اجرا شد. استالین تصمیم گرفت کولاکها را به عنوان یک طبقه از میان بردارد و مقاومت آنها در برابر ماموران دولت موجب کشتار بیرحمانه میلیونها نفر و یا تبعید آنها به سیبری شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(41, 35, '36. Кулико́вская би́тва', NULL, '1380', '759', 'نبردکولیکُف', NULL, 'در تاریخ 8 سپتامبر سال 1380 م. (18 شهریور 759 ش.) نبردی میان ارتش اردوی زرین تحت فرماندهی مامای و روسای قبایل روسیه تحت فرماندهی شاهزاده دمیتری دونسکی درگرفت. این نبرد در نزدیکی رودخانه دُن شکل گرفت و در نتیجه آن استقلال مسکو بازگشت و دولت روسیه مدرن شکل گرفت، اما باعث افول قدرت و عدم تسلط کامل مغولان نشد.\r\n\r\nКуту́зов, Михаи́л Илларио́нович Голени́щев-\r\n\r\n[1745-1813]/ [1192- 1124] میخاییل ایلاریوناویچ گالِنیشِف کوتوزف\r\n\r\nمیخاییل ایلاریوناویچ کوتوزف فرمانده کل ارتش روسیه در طول جنگ میهنی* 1812 است. او در طول زندگیاش پیروزیهای بسیاری کسب کرده است که مشهورترین آنها نبرد بارادینو* بوده است. کوتوزف در سال 1745م. (1124ش.) در سنت پترزبورگ متولد شد. او تحصیلات ابتدایی خود را در خانه گذراند و در سال 1759م. (1137ش.) وارد مدرسه نظامی توپخانه – مهندسی دربار شد. وی در سال 1769م. (1147ش.) فارغ التحصیل شد و به زودی سمت فرماندهی پیاده نظام را دریافت کرد. در سال 1770م. (1148ش.) وی را به ارتش رومیانتسف منتقل کردند. کوتوزوف همراه این ارتش در جنگ با ترکیه شرکت کرد و در سال 1771 م. (1149ش.) به سبب کسب موفقیتهای فراوان به درجه سرهنگی ارتقا یافت. وی در سال 1772م. (1150ش.) به ارتش دوم دالگاروکی درکریمه منتقل شد و در یکی از نبردهایش مجروح شد و برای درمان به اتریش فرستاده شد. کوتوزف پس از بازگشت به روسیه در سال 1776م. دوباره وارد خدمت نظام شد و به زودی درجه سرلشکری را دریافت کرد. سرلشکر کوتوزف در سال 1774 م. (1152ش.) در یکی از نبردهایش از ناحیهی چشم چپ مجروح شد اما برخلاف تصور عموم بینایی خود را از دست نداد. او در جنگ روسیه و لهستان شرکت کرد. وی پس از مرگ کاترین کبیر* نیز در دربار پاول اول* باقی ماند و درسالهای 1798 تا 1802 م. (1180-1176ش.) به عنوان فرمانده در لیتوانی، سنت پترزبورگ*، ویبورگ و فنلاند خدمت کرد. در طول جنگ میهنی 1812م. الکساندر اول کوتوزوف را به عنوان فرمانده کل نیروهای ارتش روسیه منصوب کرد. استراتژی عالی وی در طول نبردهای بارادینو* و تاروتینسکی موجب شکست ارتش ناپلئون شد.کوتوزف\r\n\r\nدر 16 آوریل 1813 (1192ش.) درگذشت و درکلیسای جامع کازان واقع در شهر سنت پترزبورگ به خاک سپرده شد.\r\n\r\n(Ле́нин) Улья́нов, Влади́мир Ильи́ч', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(42, 36, '', NULL, '1870-1924', '1302-1249', 'ولادیمیر ایلیچ اولیانُف (لنین)', NULL, 'ولادیمیر ایلیچ اولیانف (لنین) پایهگذار حزب کمونیست و دولت شوروی است. او در 10 آپریل 1870 (21 فروردین 1249) در سیمبیرسک متولد شد. خانوادهی او از قشر متوسط بودند، پدرش بازرس مدرسه و مادرش دختر پزشک بود. با توجه به حساسیت مادر فرزندان مسلط به زبان های خارجی بودند (لنین تسلط کامل به زبان آلمانی داشت، فرانسه را میخواند و صحبت میکرد، به نسبت انگلیسی را کمتر میدانست). او در سال 1887م. (1256ش.) با رتبه عالی از دبیرستان فارغ التحصیل شد. در همان سال خانواده لنین به سامارا نقل مکان کردند؛ جاییکه وی برای اولین بار با آثار مارکسیستی آشنا شد. لنین در سال 1891م. (1270ش.) وارد دانشکدهی حقوق دانشگاه کازان شد. در همان سال پنج دانشجو به دلیل توطئه در قتل تزار الکساندر سوم به دار آویخته شدند، که یکی از آنها برادر لنین، الکساندر ایلیچ اولیانوف، بود. لنین از اعدام برادرش توسط تزار سرتاپا خشم و انزجار شد. بعد از مرگ الکساندر، ولادیمیر هفده ساله با ضجه گفت:«کاری میکنم تاوان این کارشان را بپردازند! قسم میخورم!». لنین در دانشگاه به دنبال فعالیتهای سیاسی و انجمن دانشجویی غیرقانونی بود و تنها 3 ماه پس از ورودش به دانشگاه به دلیل شرکت در اغتشاشات دانشجویی از دانشگاه اخراج شد. وی پس از چند سال در آزمون\r\n\r\nورودی دانشگاه سنت پترزبورگ شرکت کرد و در رشتهی حقوق مشغول ادامه تحصیل شد. لنین در سال 1895 م. (1274ش.) به خارج از کشور رفت و محافل پراکنده مارکسیستی را در \"اتحادیه مبارزه برای آزادی طبقه کارگر\" متحد کرد. هدف اصلی او سرنگونی استبداد بود. وی در همان سال دستگیر شد و بیش از یک سال را در زندان گذراند، سپس به مدت سه سال به سیبری، به روستای شوشنسکویه تبعید شد. لنین در آنجا با کروپسکایا که یکی از تبعیدیهای پترزبورگ بود ازدواج کرد، که تا آخر عمر دستیار و همفکر لنین باقیماند. در تبعید لنین این فرصت را یافت که با سایر تبعیدیان ارتباط برقرارکند و در غنیترین کتابخانه کراسنویارسک کار کند؛ جاییکه توانست بیش از 30 مقاله بنویسد. لنین پس از تبعید همچنان به فعالیتهای انقلابی خود در داخل و در خارج از روسیه ادامه داد. در پایان اکتبر 1917م. (1296ش.) ، لنین به طور غیرقانونی از ویبورگ به پتروگراد رسید، دستور حمله به کاخ زمستانی را داد و انقلاب اکتبر شکل گرفت و پس از آن برای نخستین بار به عنوان رهبر رسمی حزب سوسیال دموکرات کارگری روسیه (بلشویک*) سخنرانی کرد. با وجود از بین رفتن دولت موقت در انقلاب اکتبر و پیروزی بلشویکها، تا سال 1922م. (1301ش.) جنگ داخلی بین طرفداران انقلاب (\"سرخها-بلشویکها*\") و مخالفان آن (\"سفیدها- منشویکها*\") ادامه داشت. جنگ به یک فاجعه ملی تبدیل شد، جان میلیون ها نفر را گرفت و کشور را در هرج و مرج و فقر فرو برد. در طول جنگ داخلی در روسیه ، لنین شخصا آغازگر و یکی از سازمان دهندگان اصلی سیاست \"سرکوب سرخ\" بود. بر اساس این سیاست لنین دستور اعدام دسته جمعی تمامی مخالفان آرمان های انقلاب و تبعید افراد غیرقابل اعتماد به اردوگاه های کار اجباری را صادر میکرد. در ژوئیهی سال 1918 (1297ش.) دستور تیرباران تزار نیکلای دوم* و خانواده اش را صادر کرد. در ماه می 1922 (1301ش.)، لنین به شدت بیمار شد. وی کمی پیش از مرگش نگران مسئله جانشینی خود شده بود. گرچه او هرگز جانشینی برای خود تعیین نکرد، آشکارا به حزب هشدار داد که نمی خواهد استالین* جانشین او شود. لنین در نامه ای به حزب که حکم آخرین وصیت او را داشت، با هشدار در مورد شیوههای کار استالین خواستار برکناری این مرد گرجستانی از سمت دبیرکلی حزب شده بود. اکثر اعضای حزب هرگز از وصیت لنین آگاه نشدند و هنگامی که این نامه در گردهمایی خصوصی کمیته مرکزی قرائت شد، لِف کامنف و گریگوری زینویف که از به حکومت رسیدن تروتسکی نظامی قدرتمند در هراس بودند، با چشم بستن بر روی جاه طلبی ها و قدرت استالین*، هشدار لنین را نادیده گرفتند و به حمایت از استالین* پرداختند. لنین پس از دومین سکته اش به منطقه گورکی نقل مکان کرد و تا آخرین سالهای زندگی خود را در آنجا گذراند. در ژانویه 1924 (1302ش.)، وضعیت سلامتی لنین ناگهان به شدت وخیم شد و وی در 21 ژانویه 1924 (1302ش.) پس از سومین سکته اش درگذشت. مقبرهی او به همراه جسد مومیایی شده اش در میدان سرخ قرار دارد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(43, 37, 'Манголо-тата́рское и́го', NULL, '1206', NULL, '', NULL, 'یوغ مغول- تاتار [585]\r\n\r\nاین اصطلاح برای اشاره به حکمرانی مغولها به روسیه استفاده می شود. مغولان به سرکردگی چنگیزخان در سال 1206م. (585ش.) حرکت خود را از سرزمین مادری خود در آسیای مرکزی به بیرون در همه جهت آغاز کردند. یکی از نخستین شهرهای روسیه که به دست مغولان افتاد ریازان در 800 کیلومتری شمال شرقی کییف بود. در طول سالهای حمله و تسلط مغول شاهزاده مسکو(ایوان سوم) با قبول ظاهری هرآنچه مغولان می گفتند زمام امور را در دست گرفت و با زیرکی برقدرت خود افزود و در سدهی پانزدهم، ضعف مغول و قدرت و اتحاد شاهزادگان باعث ظهور امپراتوری جدید روسیه شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(44, 38, '40.Меньшевики́', NULL, NULL, NULL, 'منشویک ها', NULL, 'منشویکها مانند بلشویکها* اعضای یکی از دو شاخه اصلی حزب سوسیال دموکرات و جنبش انقلابی روسیه بودند. این دو شاخه در سال ۱۹۰۳م. (1281ش.) به دنبال اختلاف نظر میان ولادیمیر لنین * و یوری مارتُف که هر دو عضو حزب سوسیال دموکرات کارگری روسیه بودند، بوجود آمدند. این اختلاف نظرها بر اساس برداشتها و قرائتهای متفاوت از مارکسیسم در دومین کنگره حزب در لندن پدید آمد. پس از انقلاب فوریه ۱۹۱۷ م. منشویکها بیشتر مناصب حکومتی روسیه را در اختیار گرفتند؛ اما این مناصب در جریان انقلاب اکتبر ۱۹۱۷م. به دست بلشویکها افتاد. سپس منشویکها کوشیدند به صورت یک اپوزیسیون قانونی درآیند، اما بلشویکها* در سال ۱۹۲۲م. (1300ش.) آنها را سرکوب کردند. در سال ۱۹۳۱م. استالین* یک سلسله محاکمههای نمایشی را علیه رهبران منشویکها انجام داد و به شدت آنها را سرکوب کرد و از صحنه سیاسی شوروی حذف کرد. از رهبران معروف و تاثیرگذار حزب میتوان به یوری آسیپُویچ مارتُف، پاول واسیلویچ آکسلورد، گریگوری والنتینویچ پلخانُف، آلکساندر نیکلایویچ پاترسُف اشاره کرد. میانه روی منشویک ها به گونهای بود که در جریان اوج انقلاب به بلشویکها نزدیک بودند و در دوران افول آن - به لیبرالها. آنها برخلاف بلشویکها که پیرو مارکسیسم رادیکال بودند، از ایده مانیفست کمونیست پیروی میکردند. آنها معتقد بودند که برای تغییرات باید دموکراتیک عمل کرد و باید به جامعه فرصت تغییر را داد اما لنین و بلشویکها عقیده داشتند که برای تغییرات باید انقلاب کرد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(45, 39, 'Мона́рхپادشاه', NULL, NULL, NULL, '', NULL, 'عنوان کلی برای اشاره به سردمدار حکومت های فرد محور و رهبر یگانه ی دولت، که با نظر خود و به تنهایی قدرت را اداره میکند نه از طریق تفویض اختیار. به جز در موارد نادر، قدرت پادشاه مادام العمر است و تاج و تخت به جانشین وی که معمولا فرزند یا یکی از افراد خاندان او است، منتقل می شود. در برخی از کشورها پادشاه یک عنوان صوری است که مسئولیت حکومتی خاصی برعهده ندارد. این سمت در کشورهای مختلف با عناوین گوناگونی مانند شاه، سلطان، امیر و یا دوک اعظم شناخته میشود.\r\n\r\nСр. импера́тор, коро́ль, царь', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(46, 40, 'Владимир Все́володович Мономах', NULL, '1125-1053', NULL, '', NULL, 'ولادیمیر فوالاداویچ ماناماخ] 503-431[\r\n\r\nولادیمیر ماناماخ یکی از فرمانروایان سلسلهی روریکویچ در روس باستان است. ماناماخ نوهی ولادیمیر مقدس است. مادر ولادیمیر ماناماخ، آنا شاهدخت بیزانسی، دختر پادشاه بیزانس بود. ولادیمیر را به نام پدر بزرگش- امپراتور بیزانس ماناماخ نامیدند. زمانیکه برادرانش بر سرجانشینی بحث داشتند، ولادیمیر حاکمان را جمع کرد و سعی کرد که آنها را آشتی دهد. او تلاش میکرد که اتحاد را در روس باستان (روس کییفی) حفظ نماید و به درخواست اهالی کییف، فرمانروای این شهر شد. وی شهرهای بسیار زیادی را در اطراف رود دنپر ساخت. در زمان فرمانروایی او بود که شروع به نوشتن تاریخ روسیه کردند. یکی از آثار به جای مانده از آن زمان که در حال حاضر در موزهی کرملین مسکو نگهداری میشود، تاج برلیان و زنجیر طلایی است که به عنوان سمبلهای قدرت پادشاهی از بیزانس برای ولادیمیر فرستادند. ولادیمیر با گیتا شاهدخت انگلیسی ازدواج کرد. او 8 پسر و 4 دختر داشت . یکی از دلایل اصلی مشهور بودن وی در تاریخ روسیه دانایی و حکمت وی بود، و با\r\n\r\nنوشتن کتاب هایی مانند \"چگونه باید زیست و چگونه حکومت کرد\" ، \"اصول تربیت فرزندان\" و ... سعی داشت آن را به نسلهای بعد از خود منتقل کند. (بگیم ماناماخ یعنی چی)', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(47, 41, 'Москва́', NULL, NULL, NULL, 'مسکو', NULL, 'مسکو یکی از باستانی ترین شهرهای روسیه است. نام مسکو برای نخستین بار در نوشته های سال 1147م. (525ش.) به چشم می خورد. تاریخ دانان \"یوری دالگاروکی\" را پایه گذار مسکو می دانند. وی درسال 1156 م. (534ش.) با ساخت یک قلعه چوبی شهر را بنا کرد. وجود باتلاقها و جنگلهای غیرقابل نفوذ واقع در سواحل رودخانه مسکو، قرارگیری در مسیر تجاری و بازرگانی دلایل اصلی برای انتخاب این منطقه به شمار میروند. از میانهی سدهی دوازدهم تا شروع قرن سیزدهم دورهی بسیار تاثیرگذاری برای پیشرفت مسکو و تبدیل آن به یک شهر قرون وسطایی بود. مسکو بزرگترین مرکز فرهنگی روسیه شد؛ جاییکه علم، معماری و هنر در آن توسعه یافت. در عرض دو قرن مسکو از یک خاننشین تبدیل به پایتخت دولت متحد روسیه شد. در سال 1721م. (1099ش.) با وجوداینکه پایتخت از مسکو به سنت پترزبورگ* منتقل شد اما کماکان این شهر موقعیت خود را به عنوان پایتخت دوم حفظ کرده بود و حتی تاجگذاری تزارها* در این شهر انجام میشد. از 12 مارس 1918 (1296ش.) مسکو* دوباره به پایتخت روسیه تبدیل شد و از 3 دسامبر 1922 (1301ش.) تا 25 دسامبر 1991 (1370ش.) پایتخت اتحاد جماهیر شوروی* بود. از واقعهی آتش سوزی مسکو در زمان جنگ میهنی* به عنوان یکی از حماسی ترین وقایع تاریخی روسیه یاد میشود.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(48, 42, 'Не́вская би́тва', NULL, '1240', '619', 'نبرد نوا', NULL, 'نبرد الکساندر یاروسلاویچ پادشاه نُوگاراد* در برابر نیروهای سوئدی در تاریخ 15 جولای سال 1240 (25 تیر 619)که با پیروزی روسها همراه شد. همین مسئله باعث شد که نام او به عنوان الکساندر نِفسکی* در تاریخ روسیه ثبت شود. این نبرد از این روی اهمیت داد که باعث حفظ سواحل خلیج فنلاند شده و اجازه قطع تجارت بین روسیه و غرب را نداد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(49, 43, '45. Не́вский, Алекса́ндр Я́рославич', NULL, '1220-1263', NULL, '', NULL, 'الکساندر یاراسلاویچ نِفسکی ]642-598[\r\n\r\nالکساندر یاراسلاویچ نفسکی حاکم و فرماندهی روسی از خاندان روریکویچ بود. در زمان حکومت او بود که روس باستان* توانست از استقلال خود در برابر غرب کاتولیک دفاع کند. معروف ترین نبرد وی در برابر سوئدی ها نبرد نوا* بود که پس از آن لقب نفسکی را دریافت کرد. وی در سال 1247م. (625ش.) پس از مرگ پدرش کنترل کییف* که توسط تاتارها نابود شده بود را به دست گرفت. وی به مدت 6 سال در برابر حملات دشمن دفاع کرد و سپس نووگاراد را به مقصد ولادیمیر ترک و در آنجا حکومت کرد. الکساندر یاروسلاویچ نفسکی در تاریخ روسیه نقش اساسی داشته است. او در طول زندگی خود در هیچ نبردی شکست نخورد و همیشه مورد علاقه و حمایت کلیسای جامع ارتدکس بود. او را میتوان یک فرمانده و دیپمات با استعداد توصیف کرد که روس باستان را در برابر بسیاری از دشمنان حفظ کرد و از لشگرکشی تاتارهای مغول جلوگیری کرد. او در 14 نوامبر 1263م. (642ش.) در گارادتس درگذشت و درشهر ولادیمیر به خاک سپرده شد. در سال 1724 (1102ش.) به دستور پترکبیر بقایای جسد وی به صومعه الکساندر نفسکی در سنت پترزبورگ *منتقل شد. امروزه خیابانها و میادین زیادی به یاد او نامگذاری شده است.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(50, 44, '46.Николай II', NULL, '1868-1918', '1296-1246', 'نیکلای دوم', NULL, 'آخرین تزار* خاندان رومانُف* که نظام سلطنتی در روسیه با او پایان یافت. وی در 14 می 1896 (1247ش.) به پادشاهی رسید. جشن تاجگذاری او در 18 می با فاجعه ای عظیم در مسکوهمزمان بود. در جریان جشن تاجگذاری و به هنگام تقسیم هدایای امپراتور، به دلیل هماهنگی نادرست مراسم و همهمهی جمعیت باعث شد که هزاران نفر جان باختند و دهها هزار نفر زخمی شدند. این اولین رویداد خونین در تاریخ سلطنت نیکلای دوم بود. در زمان سلطنت وی روسیه با وقایع ناگوار زیادی روبرو شد: شکست در جنگ با ژاپن* درسال های 1904-1905م.، یکشنبه خونین 9 ژانویه 1905 (1284ش.)، جنگ جهانی اول و .... در 14 نوامبر 1894، نیکلای با الکساندرا فئوداراونا نوه ملکه ویکتوریا انگلستان ازدواج کرد. نتیجهی این ازدواج چهار دختر و یک پسر بود. ولیعهد وی الکسِی نیکلایِویچ مبتلا به بیماری هموفیلی بود، بیماری ایکه بطور وراثتی در دربار انگلستان وجود داشت و او از مادر به ارث برده بود. بیماری وی باعث ورود گریگوری راسپوتین* به دربار تزار* شد. در سال 1913 م. (1292ش.) روسیه به طور رسمی سیصدمین سالگرد سلطنت سلسله رمانُف را جشن گرفت، اما بدیهی بود که کشور از خودکامگی خسته است و عمر این سلطنت رو به اتمام است. در اوت 1914م. (1293ش.) روسیه در اتحاد با انگلیس و فرانسه با آلمان و اتریش-مجارستان مخالفت کرد و وارد جنگ جهانی اول شد. تزار نیکلای دوم با وضعیتی روبرو شد که هیچ تزار* دیگری روبرو نشده بود: تزارها در طول جنگهای ناخوشایند فرمان رانده بودند، اما نه جنگی به خونباری جنگ جهانی اول*؛ تزارها نا محبوب بودند، اما هیچگاه کل نظام تزاری با چنین وسعتی با مخالفت مردم روبرو نشده بود؛ تزارها درجریان قحطیها به حکومت خود ادامه داده بودند، اما هیچگاه فاقد یک ارتش نیرومند برای برقراری نظم\r\n\r\nنبودند؛ تزارها شورشهای دهقانی را درهم شکسته بودند، اما هیچگاه یک تزار با اعتراضات گسترده کارگران صنعتی روبه رو نشده بود. در نتیجهی این وقایع مجلس دوما دریافت که نیکلای دوم دیگر نمیتواند برکشور حکومت کند. بدین ترتیب یک دولت موقت* تشکیل شد که تا زمان برگزاری انتخابات حکومت کند. هیئتی از نمایندگان با تزار ملاقات کرد. او که انتخاب دیگری نداشت، کنارهگیری کرد و عصر 450 ساله حکومت تزاری روسیه به سر آمد. پس از کنارهگیری نیکلای دوم، برخی از روسها اصرار داشتند که برادر او میخاییل به عنوان تزار جای او را بگیرد، اما میخاییل دریافت که بدون حمایت عمومی او فاقد هرگونه قدرت واقعی خواهد بود. دربارهی روزهای پایانی زندگی آخرین تزار روسیه و همین دلیل حاضر به قبول مسئولیت نشد. در نتیجه این تحولات و سپس انقلاب اکتبر*، تزار و خانوادهاش ابتدا به شهر تابولسک تبعید شده و پس از آن در شهر یکاترینبورگ زندانی بوده و در همان شهر توسط ارتش سرخ خانوادهی تیرباران شدند. در مورد نحوهی مرگ وی و خانواده اش (به ویژه کوچکترین دختر وی آناستازیا) روایات گوناگونی در منابع مختلف وجود دارد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(51, 45, '47.Обро́к', NULL, NULL, NULL, 'آبرُک', NULL, 'آبرُک سهم ارابی که به صورت نقدی یا جنسی پرداخت میشد.در دورهی کاترین میزان آبرُک به شدت افزایش یافت. در دههی 1760 م. آبرُک معمولا بین یک تا دو روبل برای هر مرد بود. این مبلغ به طور مداوم افزایش یافت و در دهه 1770م. به دو تا سه روبل، در دههی 1780م. به چهار و در دههی 1790م. به پنج روبل رسید.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(52, 46, '48.Октябрьская револю́ция', NULL, '1917', '1296', 'انقلاب اکتبر', NULL, 'در اکتبر 1917م. (1296ش.) نارضایتی از دولت، جنگ و گرسنگی مردم را به خیابانهای سنت پترزبورگ کشاند.کارگران وسربازان شورایی تشکیل دادند که به دنبال قدرت سیاسی بود. ارتش به اعتصابکنندگان پیوست. تزار نیکلای دوم* از سلطنت کنارهگیری کرد.کشور به دست دولت موقت* افتاد و خانواده سطنتی دستگیر شده و به شهر توبولسک فرستاده شدند. علاوه بر دولت موقت، کمیته انقلابی نظامی پتروگراد نیز وجود داشت که توسط بلشویک ها* به رهبری لنین* و تروتسکی* هدایت میشد و گروههای مسلح گارد سرخ را سازمان میداد. در 25 اکتبر (7 نوامبر طبق تقویم جدید) 1917 (16 آبان 1296) ، با تصمیم کمیته پتروگراد ، گارد سرخ در پتروگراد به دنبال وقوع جنگ داخلی* پل ها ، ایستگاههای قطار، اداره پست، تلگراف را ضبط و به کاخ زمستانی، محل اقامت دولت موقت*، حمله کرد. به واسطهی این حمله اعضای دولت دستگیر شدند و بلشویکها* ایجاد دولت جدید - شوراهای نمایندگان کارگران ، دهقانان و سربازان - را اعلام کردند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(53, 47, 'Оте́чественная война́1812', NULL, NULL, NULL, 'جنگ میهنی(1191) 1812', NULL, 'به جنگ آزادی بخش روسیه در برابر تجاوزهای ناپلئون اطلاق می شود. رویدادهای مهمی که در راستای این جنگ در سال 1812 اتفاق افتاد عبارتند از:\r\n\r\nژوئن انتقال ارتش فرانسه از طریق نمان: نیروهای فرانسه در این جنگ نزدیک به 610 هزار نفر و نیروهای روسی حدود 240 هزار نفر بودند.\r\n\r\n6-4 آگوست: نبرد اسمالنسک، تلاش ناموفق ناپلئون برای شکست دادن نیروهای اصلی روسی\r\n\r\n8 آگوست: انتصاب میخاییل کوتوزف* به عنوان فرمانده میدان\r\n\r\n26 آگوست: نبرد بارادینو*\r\n\r\n1 سپتامبر: تشکیل شورای نظامی در روستای فیلی در غرب مسکو\r\n\r\nتصمیم کوتوزف برای ترک مسکو\r\n\r\nورود نیروهای فرانسوی به مسکو\r\n\r\n6-2 سپتامبر: آتش سوزی مسکو\r\n\r\nسپتامبر- اکتبر: کوتوزف مانور راهپیمایی تاروتینسکی را انجام می دهد و فرانسوی ها را مجبور به ترک مسکو و عقب نشینی در جاده قدیمی اسمالنسک می کند.\r\n\r\nهمزمان یک جنگ چریکی در حال وقوع است.\r\n\r\n14-16 نوامبر: نبرد برزینا\r\n\r\nنوامبر- دسامبر: شکست ارتش فرانسه\r\n\r\n14 دسامبر: خروج باقیماندهی ارتش بزرگ فرانسه از روسیه\r\n\r\nساختار این مدخل کلا فرق داره با مدخل های دیگه\r\n\r\nبهتره همین اطلاعات رو به صورت جمله های یکپارچه متن بیارید', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(54, 48, '50.Отмена крепостного права', NULL, '1861', '1239', '', NULL, 'انحلال نظام ارباب رعیتی\r\n\r\nنظام سرف داری یا برده داری یا همان نظام ارباب رعیتی از دیرباز در کشورهای اروپایی و روسیه رایج بود. در این شرایط روستاییان بر روی زمین های ملاکان و دولت کار می کردند و اگر مالکی قصد فروش زمینش را داشت، آنها با زمین فروخته می شدند. الکساندر دوم در زمان پادشاهی پدرش به همراه یک گروه به بازدید از سرزمینهای سیبری رفتند و از شرایط بد زندگی مردم آگاه شد. او پس از تزارشدن دستور اجرای برنامهی اصلاحات را صادر کرد و دستور آزادی سرفها و روستاییان را صادر کرد. اما برنامهریزی برای این اصلاح کار آسانی نبود، دولت نمیتوانست تمام آن زمینهایی که مردم بر روی آن کار میکردند و به آنها حس مالکیت داشتند را در اختیار آنها قرار دهد چرا که مورد مخالفت شدید ملاکان قرار میگرفت. در نهایت در سال 1861م.(1239ش.) برنامه اصلاحات اعلام شد. اصلاحات الکساندر دوم موجب آزاد سازی 22536000 نفر شد و به همین دلیل به وی لقب آزادکننده داده شد. اما آزادی کامل سرف ها بلافاصله صورت نگرفت و برای آن دورهی زمانی دو ساله تعیین شد. در این دوره آنها ملزم به انجام وظایف پیشین خود بودند و به همین دلیل به این دوره عنوان \"موظفی موقتی\" اطلاق میشود.کشاورزان آزاد شدند و دولت میزان بسیار کمی از زمینهایی که بر روی آنها کار میکردند را با شرایط پرداخت اقساط 49 ساله به آنها فروخت. اما خوشحالی مردم از آزادی زیاد طول نکشید، چرا که این طرح نواقص زیادی داشت مردم آثار این تغییر را در زندگی خود احساس نمی کردند. به همین دلیل شورشهای فراوانی در گرفت، اما این شورش ها علیه تزار نبود، آنها علیه ملاکان شورش می کردند، چرا که معتقد بودند تزار قصد کمک به آنها را داشت، اما آنها اجازه این کار را ندادند. با مرگ الکساندر دوم آزادی کوتاه مدت دهقانان روسیه خاتمه یافت و آنها دوباره به رعیت مبدل شدند. بدین ترتیب پس از لغو نظام ارباب رعیتی در روسیه کشاورزان به مهم ترین چیزی که به دنبال آن بودند، یعنی زمین های خودشان، دست پیدا نکردند. اما به هر حال پایههای برچیه شدن آن در آینده بنا نهاده شد. الغای سرف داری تنها نخستین گام مورد نیاز برای اصلاح جامعه روسیه بود. مادامیکه یک فرمانروای خودکامه، یا صاحب تمام قدرت، و یک طبقه کوچک اشراف بر کشور تسلط داشتند، زندگی روسهای معمولی تغییر نمی کرد. شورش های دهقانی گروه رو به رشد رادیکال های جوان را به طرف اعتقاد به ناگزیر بودن انقلاب کشاند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(55, 49, '51. Па́вел I', NULL, '1754-1801', '1179-1133', '', NULL, 'پاول اول\r\n\r\nپاول اول تزار روسی، فرزند کاترین کبیر* است که پس از او به سلطنت رسید. دوران سلطنت پاول اول را گذاری بین سلطنت کاترین کبیر* و الکساندر اول* با اصلاحات لیبرال وی میدانند. پاول در سن 42 سالگی برتخت سلطنت نشست که بالاترین سن تاجگذاری را در میان تزارهای رومانوف دارد. نگرش وی به سیاست داخلی و خارجی با کاترین کبیر بسیار تفاوت داشت. به عنوان مثال او در آوریل 1797 به همراه همسرش تاجگذاری کرد، که این اولین تاجگذاری مشترک در تاریخ روسیه بود. در زمان سلطنت وی اصلاحاتی در جامعه به وجود آمد: تضعیف موقعیت اشراف، تعیین مجازات بدنی و مالیات برای اشراف، بهبود شرایط کشاورزان در جامعه، بهبود شرایط مسیحیان کاتولیک در روسیه؛ همچنین در زمینهی نظامی نیز با احداث پادگانها و واحدهای مهندسی و نقشه کشی نظامی، تعیین و تغییر لباسهای فرم، پرورش سگهای نظامی، اختصاص جوایز خاص و ... توانست نظم و انضباط ارتش را بهبود بخشد. تفاوت نگرش پاوِِل اول با کاترین کبیر* در سیاستهای خارجیاش، تاثیر بسزایی در روابط ایران و روسیه در زمان سلطنت وی میگذارد. ارتش روسیه که در زمان کاترین کبیر* به دستور وی درحال جنگ با ایران بر سر تصرف ایالات قفقاز بود، به دستور پاوِِِِل عقب نشینی کرد. او به سرعت به هر دو ژنرال (زوبُف و گودُویچ) خود دستور بازگشت از خاک ایران را داد و ارتش روسیه تمام مناطق اشغالی ایران و حتی منطقه گرجستان را هم تخلیه کرد. وی پنج سال با دستورات خاص و غیرقابل پیشبینی بر روسیه حکومت کرد. پاول اول تمام دستورات مادرش را لغو کرد و بعد از شکست ارتش روسیه از فرانسه از شیفتگان ناپلئون بناپارت شد. تصمیمات وی دولت بریتانیا را ترساند. آنها\r\n\r\nتوطئهای برای قتل تزار ترتیب دادند و با همراهی اطرافیان (از جمله الکساندر، ولیعهد وی، و درباریان) او را در سن 47 سالگی خفه کردند و به قتل رساندند. پس از مرگ پاول، تزار الکساندر 24 ساله به تخت نشست.\r\n\r\n52. Пе́рвая мирова́я война́ [1914-1918]\r\n\r\nجنگ جهانی اول [1204]\r\n\r\nنخستین جنگ در مقیاس جهانی که بین دو گروه از کشورها (متحدین و متفقین) روی داد. پس از ترور ارشیدوک فرانتس فردیناند در 28 جولای 1914 توسط یک صرب ملی گرا، امپراتوری اتریش-مجارستان به صربستان حمله کرد و روسیه به عنوان متحد سنتی صربستان شروع به آماده کردن نیروهای خود برای جنگ کرد. این امر باعث شد آلمان، متحد اتریش نیز برای جلوگیری از جنگ نابرابر به فرانسه، متحد روسیه حمله کند. حمله به فرانسه از طریق خاک بلژیک انجام شد و باعث شد که انگلستان حامی خاک این کشور نیز به آلمان اعلان جنگ کند. جنگ 4 سال به طول انجامید و قریب 10 میلیون نفر کشته برجای گذاشت. سرانجام با پیروزی متفقین درسال 1919م. و برگزاری کنفرانس صلح پاریس و امضای معاهده هایی بین کشورها جنگ به اتمام رسید. درخلال جنگ روسیه نیز وضعیت نابسامانی را تجربه کرد. نیروهای روس با تصور اینکه جنگ مدت زمان زیادی طول نخواهد کشید بدون آمادگی وارد جبهههای جنگ شده بودند، در حالیکه نیمی از آنها حتی سلاح نداشتند. شرایط جبههها از نظر دانش نظامی، غذا،سلاح و مهمات اصلا مناسب نبود.همین موضوع باعث شد که در اولین نبرد آنها با آلمانها که در تاننبرگ (شهری در لهستان) رخ داد 170 هزار سرباز روس کشته، زخمی و یا اسیر شدند. در طی این چهارسال به دلیل رسیدگی به جبهههای جنگ مواد غذایی در داخل کشورکاهش یافت، حمل و نقل دچارمشکل شد و شرایط بسیار نابسامانی در روسیه بهوجودآمد تا جایی که در سال 1917 شورشهایی برسر موادغذایی در سنت پترزبورگ به پاشد. جنگ جهانی اول، چهار امپراتوری را\r\n\r\nنابود ساخت: امپراتوری آلمان تاج و تخت را از دست داد و دولت جمهوری جایگزین آن شد، امپراتوریهای شکست خوردهی اتریش - مجارستان و امپراتوری عثمانی هر دو از هم گسیختند و امپراتوری روسیه نیز به دست انقلابیهای بلشویک افتاد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(56, 50, 'Перестро́йка', NULL, '1985-1991', '1370-1364', '', NULL, 'تجدید ساختار\r\n\r\nپِرِسترُیکا (تجدید ساختار) یک تغییر بزرگ در تاریخ شوروی* محسوب میشود که از سال 1985- 1991 (1370-1364ش.) رخ داده است. این رویداد در زمان ریاست جمهوری میخاییل گُرباچُف* رخ داده است. برخی این رویداد را عامل اصلی فروپاشی شوروی میدانند. از نظرگرباچُف برای رهایی از رکودی که در زمان بِرژِنِف به وجود آمده بود، دولت نیاز به بازسازی و اصلاح ساختارهای سیاسی، اجتماعی و اقتصادی داشت. هدف پِرِسترُیکا اصلاح و توسعهی شرایط اقتصادی و اجتماعی کشور، تجدید قوا در نظام سیاسی، افزایش روابط خارجی و شکوفایی صنعت بود. برنامهی پرسترُیکا در سه مرحله پیشنهاد شد: مرحلهی اول شامل شتاببخشیدن به توسعهی اجتماعی و اقتصادی (اوسکارنیه)، مبارزه با اعتیاد به الکل، تبدیل الگوی شتاببخشی به پرسترُیکا (تغییر ساختار)؛ شبیهسازی مفاهیم سرمایه داری (کاپیتالیستی) سود و مراکز سوددهی در نظام اقتصادی شوروی(خازراسچُت)، اعلام عمومی گلاسناست، استقلال و خصوصی سازی شرکتها؛ مرحلهی دوم شامل توسعهی کارآفرینی خصوصی و اصلاحات سیاسی؛ و مرحلهی سوم تعیین پست ریاست جمهوری و اصلاح بازار اقتصادی. پس از اجرای مرحلهی دوم کشور به دو گروه کمونیست و دموکرات تقسیم شد که باعث ایجاد تنش در محیط اجتماعی و کنترل ناپذیری فرایند پرسترُیکا شد. در این دوران بسیاری از زندانیان زمان استالین* آزاد شدند. آثار ادبی که توقف چاپ شده از جمله آثار سُلژنیتسین دوباره چاپ شدند. برنامههای انتقادی مانند \" دیدگاه- وِزگلیات\" در تلویزیون شروع به پخش شد و روزنامههای منتقدی همچون \"استدلالها و حقایق\" چاپ شدند. بسیاری از فیلم هایی که قبلا پخش آنها ممنوع شده بود مانند \"قلب سگی\" دوباره به روی پرده رفتند و حکومت درهای انتقاد از خود را گشود. گُرباچُف برای از بین بردن تحریمها و بهبود روابط خارجی با غرب امتیازات زیادی را به آمریکا داد. وی در ملاقاتی که در سال 1989م. (1368ش.) با\r\n\r\nریگان رئیس جمهور آمریکا داشت قرارداد کاهش تسلیحات نظامی و خروج نیروهای نظامی روسیه از افغانستان را امضا کرد. مرحلهی دوم که نتیجهی آن تبدیل کشور به یه کشور سوسیال دموکرات بود، محقق نشد. تناقضات در مرحلهی دوم باعث شد که جمهوری ها اعلام استقلال کنند. در سال 1990 (1369م.) لیتوانی خروج خود را از اتحاد جماهیر شوروی اعلام کرد و در همان سال سمت رئیس جمهور برای اتحاد جماهیر شوروی با رای مستقیم مردم انتخاب شد. اما این اصلاحات هیچ کدام نتایج مثبتی دربرنداشت. پیامدهای مرحلهی سوم فرایند \"پرسترُیکا\" کودتای سال 1991 (1370ش.) بود که به دلایل سیاسی، اجتماعی و اقتصادی منجر به فروپاشی اتحاد جماهیر شوروی شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(57, 51, 'Пётр I (Вели́кий)', NULL, '1672-1725', NULL, '', NULL, '[1103-1151] پتر اول (کبیر)\r\n\r\nپتر اول معروف به پتر کبیر تزار روسی و مشهورترین نماینده خانواده رمانف* است. پتر اول نوه میخاییل*، اولین تزار* از سلسله رمانف* است. او در ده سالگی به عنوان تزار* انتخاب شد، اما در واقع خواهر بزرگترش، سوفیا، برکشور حکومت می کرد. در سال 1689م. (1067ش.) قدرت به پتر هفده ساله رسید. او مانند بسیاری از اشراف در خانه دوران تحصیل را گذراند و در سال 1697م. (1075ش.) به صورت ناشناس راهی اروپا شد تا به عنوان یک متخصص فنی ساده با نام پتر میخایلف تحصیل کند. او در رشته علوم دریایی، توپخانه و کشتی سازی تحصیل کرد و برای مدتی در هلند، آلمان و انگلستان مشغول به کار شد. در این مدت او همواره به دنبال جذب صنعتگران ماهر برای فعالیت در روسیه بود و توانست پس از پادشاه شدن، یک ارتش منظم و یک ناوگان با سلاح ها و توپخانه های مدرن در زمان خود ایجاد کند. او شهر سنت پترزبورگ را بنا نهاد که به مدت دو قرن پایتخت روسیه بود. در\r\n\r\nزمان او جنگ با چارلز دوازدهم پادشاه سوئد که برای تصرف اوکراین آمده بود در گرفت. این جنگ با پیروزی روسها به پایان رسید و چارلز دوازدهم به ترکیه گریخت. در نتیجه این پیروزی، روسها لهستان را آزاد وکشورهای حوزهی دریای بالتیک را فتح کردند. در سال 1721م. (1099ش.) پتر لقب امپراتور* را برگزید و در نتیجهی آن روسیه به یک امپراتوری تبدیل شد. پتر مرزهای روسیه را از شمال دریای بالتیک تا جنوب دریای آزوف گسترش داد. او روسیه را در مسیر اروپایی شدن قرار داد و اصلاحات اقتصادی و اداری زیادی در کشور ایجاد کرد. اصلاحات پتر به تقویت دولت متمرکز کمک کرد. در طول سالهای سلطنت وی، تعداد کارخانه ها ده برابر شد؛ سازمانها و وزارتخانه های مختلفی ایجاد شد؛ نقش کلیسا در تصمیم گیری های دولتی کاهش یافت؛ پایه و اساس آموزش نظاممند در روسیه ایجاد و مدارس و موزه های بسیاری افتتاح گردید. در دوران حکومت پتر همه فرزندان اشراف ملزم به گذراندن دوران مدرسه شدند و بسیاری از نجیب زادگان برای تحصیل به اروپا اعزام شدند .پوشکین درباره او نوشت: \" هم یک دانشگاهی، هم یک قهرمان، هم یک دریانورد و هم یک نجار بود؛ او در واقع یک کارگر همیشگی بود که با تمام روح و جان خود بر تخت سلطنت تکیه زده بود.\" شخصیت پترگرم و تندخو بود، تجمل را دوست نداشت، در خانهای متوسط زندگی می کرد، مستبد نبود و مردم عادی را دوست داشت. پتر اول در پنجاه و سه سالگی درگذشت و پس از مرگ او، همسرش کاترین اول ملکه شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(58, 52, 'Подкула́чник (подкула́чни́)', NULL, NULL, NULL, 'پادکولاچنیکی', NULL, 'واژهای است برای خطاب به طرفداران کولاکها*که در برابر اشتراکی کردن مزارع توسط استالین مقاومت کردند. این گروه شامل کشاورزان متوسط و فقیری میشد، که ترجیح میدادند اختیار مزرعه کوچک خود را در دست داشته باشند و به صورت رعیت دولت در نیایند. این گروه از کشاورزان نیز همانند کولاکها توسط حکومت مرکزی قلع و قمع شدند\r\n\r\n56. Потёмкин-Таври́ческий, Григо́рий', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(59, 53, 'Алекса́ндрович', NULL, '1739-1791', NULL, '', NULL, 'گریگوری الکساندرویچ پاتیُمکین تاوریچسکی [1169-1117]\r\n\r\nگریگوری الکساندرویچ پاتیُمکین تاوریچسکی در سال 1739 م. (1118ش.) در اسمُلِنسک چشم به جهان گشود. وی یکی از سیاستمداران و نظامیان محبوب دربارکاترین کبیر*بود. او بارها درسیاست خارجی از منافع روسیه دفاع کردو در داخل کشور نیز خدمات بسیاری انجام داد و در سمتهای فراوانی فعالیت داشت: عضو شورای دربارشاهنشاهی، فرماندهی ناوگان جنگی با درجه سرهنگ دومی، فرمانده عالی ارتش زره پوش، فرمانده سپاه سواره نظام، معاون رئیس دانشکده نظامی؛ وی به سرکوب قیام پوگاچف کمک کرد و یک هنگ از سربازان قزاق وفادار برای دفاع از میهن تشکیل داد. او ازحامیان خدمت سربازی بود اما برای آن شرایط استخدامی و حقوق تعریف کرد. یکی از بنیانگذاران ناوگان دریای سیاه بود و آغازگر هیات دریاداری دریای سیاه بود. خدمات بیشائبه وی تا حدی پیش رفت که سرزمین کریمه و لقب کنیاز به وی اعطا گردید. و تا پایان عمر یکی از نزدیکترین، فداکارترین و بانفوذترین همکاران امپراتریس محسوب میشد. وی در سال 1791م. (1169ش.) در حالیکه از مذاکرات صلح رومانی باز میگشت براثر تب درگذشت.\r\n\r\n57. Ра́зин, Степа́н (Стенька) Тимо́феевич', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(60, 54, '', NULL, '1630-1671', '1049-1008', 'استپان تیموفیویچ رازین', NULL, 'استپان تیموفیویچ (استنکا) رازین سردار قزاق و رهبرنیروهای قزاق در قیام کشاورزان علیه حکومت مرکزی است. قیام دهقانان به رهبری او در سال 1671م. (1050 ش.) و با خیانت قزاقها از ترس از دست دادن آزادی و خودمختاری، توسط نیروهای تزار سرکوب شد. وی را در 6 ژوئن 1671 (16خرداد 1050) سر بریده و سر او را بر نیزه کردند. او در تاریخ روابط ایران و روسیه به واسطهی تصمیم به فتح قسمت های ایرانی دریای خزردر سالهای 1667-1669م. (1046-1048ش.) شهرت دارد. وی با نیروهای خود به سمت شمال ایران حرکت کرد، اما هنگامیکه دولت روسیه از این تصمیم باخبرشد، به او دستور بازگشت به روسیه را داد. رازین به فرمان تزار توجهی نکرد و این سرپیچی به نبرد ارتش تزار با نیروهای او درآستراخان ختم شد. باوجود کشته شدن بسیاری از نیروهایش، رازین به راه خود ادامه داد و شهرهای دربند و باکو را به محاصره درآورد، همچنین در شهرهای رشت و فرح آباد (ساری) به قتل و غارت و تجاوز پرداخت. در منابع آمده است که وی پس از آن جهت اعلام وفاداری و اخذ اجازه اقامت در ایران نزد شاه سلیمان صفوی رفت، اما شاه برای جلوگیری از جنگ بین ایران و روسیه درخواست وی را ردکرد. فلکلورها و آثار ادبی روسی سخن از عشقی میگویند که بین رازین و شاهدخت ایرانی بوده است. از جمله ی آنها میتوان به شعر \" صخره استپان رازین – (Утес Степана Разина\" اثر آ.آ. ناوروتسکی و \"из-за острова на стрежень- از پشت جزیره به سوی رود خروشان \" اثر د.ن. سادونیکوا اشاره کرد. او نهایتا برای اعلام وفاداری به نیروها و سرزمین خود و رود ولگا، معشوقهی خودرا درحالی که میزان زیادی طلا، جواهرات و الماس همچون ملکه به او آویخته بود با دست های بسته به درون ولگا انداخت.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(61, 55, '58. Распу́тин, Григо́рий Ефи́мович', NULL, '1869-1916', NULL, '', NULL, 'گریگوری یفیماویچ راسپوتین [1294-1247]\r\n\r\nگریگوری یفیماویچ راسپوتین در 21 ژانویه 1869 (2بهمن 1247) در روستای پاکرُفسکایه یکی از روستاهای سیبری به دنیا آمد. براساس برخی از منابع از آنجایی که در روستا مدرسه نبود وی درکودکی خواندن و نوشتن نمیدانست. طبق گفتههای هم روستاییانش او چشم بصیرت داشت، مثلا اگرکسی در روستا دزدی میکرد، میتوانست بگوید دزد چه کسی است و آن شیء را کجا قرار داده. با این وجود وی وجهه خوبی در در روستا نداشت. او در 19 سالگی ازدواج کرد و 3 فرزند داشت. در سن 28 سالگی شروع به زیارت صومعه های روسیه،اوکراین، اورشلیم کرد و در سال 1904م. (1282ش.) برای اولین بار وارد سنت پترزبورگ شد. کم کم مردم شهر فهمیدند که شفادهندهی سیبریایی به شهر آمده، این شهرت تاجایی پیش رفت که او را برای درمان فرزند نیکلای دوم* به دربار دعوت کردند، او توانست بیماری هموفیلی شاهزاده را درمان کند. این عمل وی باعث نفوذش در دربار شد، و به هنگام جنگ جهانی اول که شاه در جبههها بود و همسرش الکساندرا در پایتخت، راسپوتین کاملا در اداره امور مملکت دخالت میکرد،به تمام دوستان نزدیکش سمتهای دولتی داد و تاجایی که میتوانست با حرف هایش الکساندرا همسر پادشاه را تحت تاثیر قرار می داد تاجایی که در طول یکسال 4 نخست وزیر در روسیه عوض شد. هرج و مرجی که او در روسیه ایجاد کرد بود باعث خشم همهی درباریان شده بود، بههمین دلیل یوسُپُف که خود از خاندان سلطنتی بود تصمیم به قتل او گرفت. اورا به مهمانی دعوت کردند و در غذایش سم ریختند. اما بهگفته حاضرین در جمع سم بر روی او اثر نکرد و یوسپف اورا با گلوله زد. او نه تنها در آن لحظه نمیمیرد بلکه تا خیابان را راه می رود. نهایتا اورا به رودخانه نوا میاندازند. با اینکه تعداد افراد حاضر در این قتل زیاد بوده است اما متاسفانه اطلاعات دقیقی از نحوهی مرگ او در دست نیست، برخی میگویند پزشکی که سم را به آنها داده بود نهایتا به خاطر قسم بقراط منصرف میشود وپادزهر در غذا می ریزد. در کل زندگی و مرگ راسپوتین پر است از راز و رمز های فراوان که هنوز هیچ منبعی به طور دقیق نمیتواند از آن صحبت کند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(62, 56, 'Ре́штский Догово́р', NULL, '1732', '1110', 'عهدنامه رشت', NULL, 'قراردادی بین ایران و روسیه است که در مورد فعالیت های نظامی مقابل ترکیه می باشد. در زمان پادشاهی شاه عباس سوم و نایب السلطنگی نادرشاه که با سلطنت آناایوانونا برادرزاده پترکبیر* در روسیه همزمان بود، تغییرات مثبتی در روابط ایران و روسیه به وجود آمد. این روابط مثبت منجر به امضای عهدنامهی رشت در تاریخ 21 ژانویه 1732 (1 بهمن 1110) (در شهر رشت) شد. طبق این قرارداد روسیه نواحی مازندران، گیلان و استراباد را به ایران بازگرداند و ایران متعهد شد که امتیاز تجاری به روسیه بدهد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(63, 57, '60. Рома́нов,Михаи́л Фёдорович', NULL, '1596-1645', '1024-975', 'میخاییل فئوداراویچ رمانُف', NULL, 'پادشاه روسی ملقب به میخاییل اول و نخستین فرمانروای خاندان رمانُف بود که تا سال 1917م. (1296 ش.) بر روسیه حکومت کردند. در زمان دشواری* و پس از درگذشت باریس گادونُف* دوباره مشکلات برسر جانشینی آغاز شد و عدم توافق اشراف و درباریان باعث شد که دولت سوئد و لهستان به فکرحمله به روسیه بیفتند و نهایتا لهستان موفق شد مسکو پایتخت روسیه را تسخیرکند. آنها به دنبال زمینه سازی برای انتصاب فرزند پادشاه لهستان به عنوان تزارمسکو بودند. دراین شرایط بود که روسها برای جلوگیری از رهبری یک پادشاه کاتولیک برخود، گردهم آمدند و میخاییل رمانُف نوهی 16 سالهی خواهر ایوان مخوف را به پادشاهی برگزیدند. وی با توجه به شرایط سنی نقشی در انتخاب خود به عنوان تزار نداشت و حتی از این انتخاب بی خبر بود. شروع حکومت برای میخاییل اول با مشکلات متعددی همراه بود؛ خزانه خالی، حملات قزاقها، سرزمینهای غارت شده، از دست دادن نُوگاراد که توسط سوئدیها تسخیر شده بود، از جمله مشکلاتی بودند که باید فورا برطرف میشدند. دولت روسیه تصمیم گرفت که از کشورهای ثروتمند آن زمان هلند، انگلستان و ایران وام بگیرد تا بتواند هرچه سریعتر این مشکلات را حل کند. و نهایتا زمانی که پدر او از اسارت لهستان آزاد شد و به کشور بازگشت، زمام امور را در دست گرفت. در زمان او آتشبس مابین کشورهای مشترک المنافع اعلام شد، صلح با سوئد صورت گرفت و قرارداد عدم تجاوز از سوی کریمه امضا شد. میخاییل یکم 49 سال زندگی کرد حاصل آن 10 فرزند بود که باعث تثبیت قدرت سلسله ی نوپای رمانُف بودند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(64, 58, 'Рома́новы (Дом Рома́новых)', NULL, '1613-1917', NULL, '', NULL, '[ 1296-991]خاندان رُمانُفها\r\n\r\nسلسلهی رُمانُفها در سال 1613م. و با شروع سلطنت میخاییل رُمانُف پایهگذاری شد. حکومت رُمانُفها بر روسیه با اتفاقات بسیاری از جمله اروپایی شدن این کشور، تبدیل آن به امپراتوری (Петр I →)، شکست نیروهای ناپلئون*، انحلال نظام ارباب رعیتی* همراه بود. سلطنت این خانواده بر روسیه در سال 1917م. (1295ش.) با روی کار آمدن بلشویکها و کنارهگیری نیکلای دوم* از سلطنت به پایان رسید. تزارها و امپراتورهای این خاندان عبارتند از: میخاییل فئوداراویچ*، آلکسی میخایلویچ، فئودار آلکسیویچ، سوفیا آلکسیونا، ایوان الکسییویچ، پتر اول*، کاترین اول*، پتر دوم ، آنا ایوانونا، آنا لئاپُلداونا، یِلیزاوتا پتروونا، پتر سوم، کاترین کبیر*، پاول اول*، الکساندر اول*، نیکلای اول، الکساندر دوم، الکساندر سوم، نیکلای دوم*.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(65, 59, 'Русско-японская война', NULL, '1904-1905', NULL, '', NULL, '[1283-1282] جنگ روسیه و ژاپن\r\n\r\nجنگ میان روسیه و ژاپن که بر سر منطقهی پورت آرتور و شبه جزیرهی منچوری (شبه جزیره لیائودونگ) درگرفت. پیش زمینهی این جنگ مربوط به نخستین جنگ چین و ژاپن می باشد که در سالهای 1895-1894م. (74-1273ش.) اتفاق افتاد. پس از آن جنگ ژاپن شبه جزیره لیائودونگ را به دست آورد و روسیه به عنوان متحد فرانسه و آلمان، ژاپن را مجبور به ترک این قسمت از خاک چین کرد. در سال 1896، پیمان روسیه و چین در مورد اتحاد دفاعی علیه ژاپن منعقد شد. چین به روسیه امتیاز اعطای راه آهن از چیتا به ولادیواستُک از طریق منچوری (شمال شرقی چین) را داد و آنها در سال 1897 م. (1276ش.) شروع به ساخت خط راه آهن معروف به راه آهن چین شرقی کردند. در سال 1898 روسیه قسمت جنوبی شبه جزیره لیائودونگ ، موسوم به منطقه پورت آرتور را به مدت 25 سال اجاره کرد. از مارس 1898، این بندر به پایگاه ناوگان روسیه تبدیل شد و همین امر منجر به تشدید مناقشات بین ژاپن و روسیه شد. در نتیجه در سال 1905- 1904 (1283-1282ش.) حملهی ژاپن به ناوگان دریایی روسی مستقر در منطقهی پورت آرتور منچوری آغاز شد. ژاپن توانست با پشتیبانی نظامی انگلستان نیروهای روسی را شکست دهد، شکستی که دور از انتظار نیروهای روسی بود.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(66, 60, 'Русь', NULL, NULL, NULL, 'روس باستان', NULL, 'روس باستان اصطلاحی است که به دو دورهی تاریخی حکومت روس کییفی و مسکو اشاره دارد. روس کییفی نام دولت قرون وسطایی اروپایی بود که در اواخر سدهی نهم میلادی تشکیل شد و پس از حملهی مغولها از میان رفت. شکل اولیهی نظام سیاسی روسها، شاهزادهنشینی نام داشت. مرکزیت این شاهزادهنشینی در ولیکی نُوگاراد* قرار داشت. در سال 882 م. وایکینگها شهر کییف را از تصرف خزرها بیرون آوردند و آن را پایتخت روس کییفی نمودند. این دولت در سدهی یازدهم میلاددی به اوج خود رسید و مرزهایش از جنوب تا دریای سیاه، از شرق تا رودخانهی ولگا، از غرب تا پادشاهی لهستان و لیتوانی گسترش یافت. اوج شکوفایی روسکییفی در زمان فرمانروایی ولادیمیر مقدس*و پسرش یاراسلاول اول بود که روسها مسیحیت را پذیرفتند و نخستین قانون به یکی از زبانهای اسلاوی شرقی به نام روسکایا پراودا پدید آمد. فرمانروایان روس کییفی از تبار نروژیهای باستان و گروهی از وایکینگها بودند که بر اکثریتی از اسلاوها فرمان می راندند. یکی از نقص های دوران حکومت کییف عدم وجود نظم سیاسی و اجتماعی و ارتباط میان ادوار گذشته و زمانهای پس از آن بود که باعث سقوط و انحطاط روس کیفی شد. و نهایتا دولت روسکیفی با حملات مغولها به طور کامل از میان رفت. تجزیه اقتدار سیاسی توسط شاهزادگان و از میان رفتن اهمیت تجاری کییف که در مسیر اتصال شرق و غرب قرار گرفته بود مراحل پایانی این دوره را مشخص میسازد. در دوران حملات مغولها، مسکو شهر کوچکی در شاهزاده نشین ولادیمیر بود. در سال 1325 مسکو به مرکز سراسقفی کلیسای ارتدکس تبدیل شد. از آن زمان به بعد منافع مسکو و کلیسای ارتدکس به شدت در هم آمیخت.کلیسا با بهرهگیری از قدرت معنوی و اقتصادی و نیز جایگاه ویژه خود که مورد حمایت مغولها بود ( زمینهای کلیسا و کشیشان از همهی محدودیتها و نیز پرداخت مالیات معاف بودند) از اهداف حاکمان مسکو حمایت می کرد. یکی از عوامل مهم در پیشرفت این شهر جایگاه پر اهمیت\r\n\r\nمسکو در شبکه رودخانهها بود. سفر از مسکو به دریاهای بالتیک، سفید، کارا، سیاه و خزر در مسیر آبی صورت میگرفت. همین امر جایگاه مسکو را چه در جنگ و چه در تجارت مستحکم میساخت.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(67, 61, '64. Рю́рик', NULL, '830-879', '257-208', 'روریک', NULL, 'روریک اولین پادشاه روس باستان و موسس سلسلهی روریکویچ* است. رهبران قبایل اسلاو شرقی درزمان گذشته کنیاز* نامیده می شدند. بر اساس افسانهها معروف ترین کنیاز شهر نُوگاراد گاستامیسل بود. دختر او اومیلا با کنیاز اسکاندیناویایی ازدواج کرد و پسری به نام روریک* را به دنیا آورد. در سال 859 م. (239ش.) ، اهالی نُوگاراد ، به دنبال اجتناب از درگیریهای داخلی، نزد روریک رفتند و از او درخواست کردند که فرمانروایی شهر را برعهده بگیرد. روریک از سال 862 م. (241ش.) پادشاه نُوگاراد شد. این واقعه آغاز حکومت روس باستانُ و سلسله ی روریکویچ* در روسیه شد. دو سال بعد، همکاران روریک اسکولد و دیر کیف را اشغال کردند و آن را از خراج خزرها آزاد کردند. در سال 879م. (257ش.)، روریک درگذشت و قدرت را به خویشاوند خود آلگ منتقل کرد و پسر کوچکش ایگور را به او سپرد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(68, 62, '.Рю́риковичей', NULL, '862-1584', '962-240', '', NULL, 'خاندان روریکُویچ\r\n\r\nتاریخ روسیه باستان *با سلطنت روریک* آغاز میشود. در آن زمان، اتحادیههای قبایل اسلاوهای شرقی در قلمرو روسیه دارای تمام نشانه های تشکیل یک دولت مرکزی بودند. از مشهورترین حاکمان آن زمان میتوان به کی که در قرن 5 کییف* را تاسیس کرد و گاستِمیسل که در قرن 9 اتحادیه اسلاوها را در اطراف نووگاراد* اداره میکرد، اشاره کرد. در سال 859 م. (237ش.) اهالی نوگاراد* به دنبال اجتناب از درگیریهای داخلی از روریک درخواست کردند که حاکم آنها شود و او از سال 862 م. (240ش.) در آنجا مستقر شد. در سال 879 م. (257ش.) روریک* درگذشت و قبل از مرگش قدرت را به خویشاوند خود آلگ منتقل کرد و پسر کوچکش ایگور را به او سپرد. روس باستان در آن زمان توسط همسایگان جنگجو محاصره شده بود. از شمال قبایل نورمن و از شرق و جنوب خزرها و پچنگ ها به آن حمله میکردند. زمانی که قدرت به دست شاهزاده سویتاسلاو ایگُرویچ نوه روریک رسید، وی در راستای سیاستهای خود درجهت تقویت روسیه، به جنگ جنگجویان پِچِنِگ رفت و توانست آنها را شکست دهد. در زمان سلطنت پسرسویتاسلاو، شاهزاده ولادیمیر مقدس*، مسیحیت به عنوان دین رسمی معرفی شد. در زمان حکومت او آموزش و پرورش گسترش یافت و معابد ساخته شدند. وی که از حاکمان بزرگ روسیه باستان به شمار می رود، فعالیتهای چشمگیری از جمله تثبیت و تقویت جایگاه این کشور، تاسیس شهرهای جدید و پایه گذاری دین و فرهنگ مسیحیت در این سرزمین را انجام داد. روس باستان در دوران فرمانروایی پسر\r\n\r\nولادیمیر مقدس*، یاراسلاو حکیم، به رفاه بیسابقه ای دست یافت و روابط بین المللی آن تقویت شد. یکی از بزرگترین رویدادها در زمان حکومت یاروسلاو حکیم ایجاد مجموعه قوانین \"حقیقت روسیه\" بود. وی قبل از مرگش در سال 1054 م. (432ش.) قلمرو فرمانروایی خود را بین پنج پسر و نوه اش ولادیمیر ماناماخ* تقسیم کرد. در نتیجه کییف* اهمیت اصلی خود را از دست داد، قلمروهای مستقل پدید آمدند که هر کدام توسط یکی از افراد خاندان روریکوویچ اداره میشد. در سال 1147 م. (525ش.) یوری دالگاروکی پسر ولادیمیر ماناماخ مسکو را بنا نهاد. یک قرن بعد در سال 1223م. (601ش.) حملهی مغول* صورت گرفت و روسها شکست سختی را متحمل شدند. مغولها بیش از 200 سال در روسیه ماندند و این کشور را تضعیف کردند. آلمانی ها و سوئدی ها با بهرهگیری از ضعف روسیه، همزمان از شمال به مرزهای این کشور حمله میکردند و نبردهایی از جمله نبرد نوا* درگرفت. پس از گذشت 200 سال و با روی کار آمدن ایوان سوم و افزایش قدرت پایتخت پادشاه از دادن خراج به مغولها امتناع کرد. خان مامای (خان مغول) تصمیم گرفت روسها را مجازات کند و در سال 1378م. (756ش.) لشکر خود را به روسیه فرستاد، اما آنها توسط شاهزاده مسکو* دیمیتری ایوانوویچ شکست خوردند. در سال 1380 م. (758ش.) خان مامای در راس یک ارتش جدید و حتی بزرگتر به روسیه حمله کرد و نبرد کولیکُف* اتفاق افتاد و در نتیجه ارتش خان مامای به کلی شکست خورد. وحدت کامل سرزمین های روسیه به دوران واسیلی سوم (1505-1533م.، 883-911ش.) برمی گردد. سپس سرزمین پسکوف و امپراتوری ریازان به مسکو پیوستند و شهر باستانی اسمولنسک از لیتوانی باز پس گرفته شد. در دوران زمامداری این خاندان وسعت سرزمین روسیه افزایش قابل توجه ای یافت. نقطه ی اوج این گسترش در زمان ایوان سوم اتفاق افتاد که با پنج برابر شدن قلمرو روسیه همراه بود. انتخاب نشان عمومی عقاب دو سر، وضع قوانین یکسان برای کل کشور و ایجاد قانون برده داری از دیگر اتفاقات مهم دوران حکومت ایوان سوم هستند پس از مرگ فئودور پسر ایوان مخوف*سلسلهی روریکویچ به پایان رسید و پس از یک دوره آشوب* خاندان رومانف* سلطنت خود را بر امپراتوری روسیه آغاز کردند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(69, 63, '66.Са́нкт-петербу́ргский (мирный) догово́р', NULL, '1723', NULL, '', NULL, '[1102] عهدنامهی سنت پترزبورگ\r\n\r\nعهدنامه ای که در تاریخ 12 سپتامبر 1723 (21 شهریور 1102) بین دولت شاه تهماسب دوم (صفوی) و دولت پترکبیر* امضا شده است. براساس این عهدنامه دولت ایران تمامی مناطق قفقاز جنوبی وغرب دریای خزر یعنی داغستان، شیروان، مازندران، گیلان و استرآباد را به دولت روسیه واگذار میکرد و در ازای آن دولت پتر متعهد میشد از ایران در برابر شورشیان افغان حمایت کند. شاه تهماسب دوم به محض اطلاع از مفاد این معاهده آن را بی اعتبار خواند و اعلام کرد که اسماعیل بیگ* بدون اجازه او این قرارداد را امضا کرده است. اما با ورود ارتش عثمانی به خاک ایران و سخت تر شدن اوضاع برای باقی مانده نیروهای شاه تهماسب دوم مجبور به پذیرش رسمی این معاهده شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25');
INSERT INTO `historical_terms` (`id`, `sort_index`, `headword_ru`, `stress`, `date_gregorian`, `date_solar`, `equivalent_fa`, `qr_code`, `interpretation`, `short`, `definition`, `history`, `image`, `created_at`) VALUES
(70, 64, '67.Са́нкт-петербу́рг', NULL, NULL, NULL, 'سنت پترزبورگ', NULL, 'این شهر در تاریخ 27 مه 1703 (6 خرداد 1082) تاسیس شد. پتر* شهر را به نام پترمقدس نامید، کسی که از آموزههای مذهبی او بهره میجست. سنت پترزبورگ پایتخت امپراطوری روسیه شد و تا سال 1918 م. پایتخت باقی ماند. روسیه با هدف دسترسی به دریای بالتیک 200 سال بر سر این زمین با سوئد جنگید و در نهایت در زمان پتر کبیر به این مهم دست یافت. پتر برای حفاظت از شمال روسیه تصمیم گرفت قلعه و بندری بر روی رودخانه نوا که به دریای بالتیک می ریزد بسازد. با تاسیس این شهر فرصت ارتباط با اروپا از طریق دریای بالتیک فراهم شد. به همیندلیل سنت پترزبورگ را «پنجره رو به اروپا» مینامند. همچنین این بندر روسیه را به دریای سیاه نیز متصل میکردکه برای توسعه اقتصاد کشور نقش بسیارمهمی را ایفا میکرد. پتر با تاسیس این شهر پایتخت را از مسکو به سنت پترزبورگ منتقل کرد. در طول تاریخ روسیه نام این شهر چندین بار دچار تغییر شد. در سال 1914م. با تغییر ریشه آلمانی، آن را پتروگراد (شهرِ پتر) نامیدند. این شهر پس از مرگ لنین*، رهبر انقلاب اکتبر*، درسال 1924 م. لنینگراد* نامیده شد و در سال 1991م. به نام اولیه خود یعنی سنت پترزبورگ بازگشت.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(71, 65, '68. Сму́тное вре́мя', NULL, '1598-1613', NULL, '', NULL, 'دوران آشوب[991-976]\r\n\r\nدرسال های 1603-1602م. (982-981 ش.) سرمای وحشتناک محصولات کشاورزی را از بین برد و مردم برای زنده ماندن دست به قتل و غارت می زدند. این درحالی بودکه دولت روسیه نیز وضعیت نابسامانی داشت. پس از مرگ فئودور پسر ایوان مخوف* آخرین پادشاه سلسلهی روریکویچ* درسال 1598م. (977 ش.) به دلیل نداشتن جانشین شوهر خواهر وی باریس گادونُف* تزار* شده بود. با فزونی یافتن مرگ و میر ناشی از قحطی، گادونُف* می خواست مواد غذایی موجود در انبارهای دولتی را بین نیازمندان تقسیم کند. اما از آنجاییکه اشراف و درباریان او را به عنوان تزار به رسمیت نمی شناختند به فرمان های او عمل نمی کردند و از انجام هرگونه عملی که موجب افزایش محبوبیت وی در میان مردم می شد جلوگیری میکردند. این قحطی 15 سال به طول انجامید و به گفتهی مورخان تنها در مسکو بیش از یکصد هزار نفر جان خود را از دست دادند.\r\n\r\n69.Сою́з Сове́тских Социалисти́ческих Респу́блик', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(72, 66, 'اتحاد جماهیر شوروی سوسیالیستی]1370-1301 [', NULL, NULL, NULL, '(СССР)[1922-1991', NULL, 'اتحاد جماهیر شوروی سوسیالیستی در سال 1922م. (1301ش.) پس از پیروزی بلشویکها بر دولت موقت به وجود آمد. این اتحاد از این نظر حائز اهمیت است که به واسطهی آن کشوری با وسعت 22 میلیون کیلومتر مربع در نقشهی جهان ظاهر شد که 6/1 کرهی زمین را در بر میگرفت. جمهوریهای بلاروس، اوکراین، روسیه و قفقاز جنوبی در 29 دسامبر 1922 (1301 ش.) پیمان ایجاد اتحاد جماهیر شوروی را امضا کردند. از دلایل ایجاد دولت جدید میتوان به جلوگیری از دخالت کشورهای دیگر، انزوای اقتصادی از سوی کشورهای دیگر و نیاز به متمرکز سازی توان دفاعی کشور را نام برد. اولین کشورهایی که اتحاد جماهیر شوروی را به رسمیت شناختند عبارت بودند از: افغانستان، آلمان، ایران، مغولستان، لهستان، فنلاند و ترکیه. در سال 1924م. (1303ش.) قانون اساسی اتحاد جماهیر شوروی سوسیالیستی به تصویب رسید. ایجاد این اتحاد باعث بازیابی سریع اقتصاد نابود شده در جنگ داخلی شد.\r\n\r\nبدین ترتیب، شوروی به یکی از ابرقدرتها در عرصه بینالمللی تبدیل شد که در بسیاری از زمینههای نظامی و صنعتی با کشورهای غربی در رقابت بود، عنوان دومین کشور سازندهی سلاح هستهای در دنیا را به خود اختصاص داد و موفق به ارسال نخستین ماهواره و پس از آن نخستین انسان به فضا شد. این کشور در ۲۵ دسامبر ۱۹۹۱(1370ش.) با استعفای میخاییل گرباچُف* و اعلام استقلال دوازده جمهوری تشکیل دهنده منحل شد و حقوق و تعهدات آن به جمهوری فدراتیو روسیه به ارث رسید.\r\n\r\n70. (Стали́н), Ио́сиф Виссарио́нович Джугашви́ли', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(73, 67, '', NULL, '1879-1953', '1332- 1258', 'یوسف ویساریوناویچ جوکاشویلی (استالین)', NULL, 'ایوسف ویساریوناویچ استالین (جوکاشویلی) در 21 دسامبر 1879 ( 30 آذر 1258) در شهر گوری گرجستان متولد شد. گرجستان در آن زمان جزئی از خاک روسیه بود. او در سال 1894 از مدرسه الهیات گوری فارغ التحصیل شد و در همان زمان وارد حوزهی علمیهی ارتدکس تفلیس شد. در آگوست 1898م. (30 مرداد 1277) به حزب سوسیال دموکرات کارگری روسیه پیوست و در سال 1899 م. به دلیل شرکت در محافل مارکسیستی از حوزه علمیه اخراج شد. وی در دوران زندگی خود بارها به دلیل فعالیت های سیاسی زندانی و تبعید شد، و بارها توانست با تغییرچهره و نام فرار کند و در مناطق مختلف به فعالیت های حزبی خود ادامه دهد. وی قبل از بازگشت لنین فعالیتهای کمیته مرکزی وکمیته بلشویکهای سنت پترزبورگ را هدایت میکرد. انتصاب استالین در سال 1922م. (1301ش.) به عنوان دبیر کمیته اجرایی حزب نقش بسزایی در شکست رقبا و انتخاب او به عنوان رهبر پس از لنین*\r\n\r\nداشت. در زمان رهبری وی صدها نفر در گروه \" دشمنان مردم\" قرار گرفتند و تیرباران شدند. تصفیهیخونین* عنوانی بود که به کشته شدن بسیاری از دانشمندان، متخصصان، رهبران نظامی و شهروندان اطلاق شد. سرکوبهای آن زمان جان میلیونها نفر را گرفت. همزمان با این وقایع، روند مدرنیزه شدن کشور نیز در حال اجرا بود. با سیاست سختگیرانهی استالین، سوسیالیسم با سرعت بیشتری ساخته شد. همهی منابع در اختیار توسعهی صنعتی کشور قرار گرفتند. برنامهی پنج سالهی توسعه تبدیل به قانون و لازم الاجرا شد. به واسطهی این که کشور فاقد متخصصان کافی برای به سرانجام رساندن این برنامه بود، از متخصصان خارجی جهت آموزش کارگران و مهندسان شوروی دعوت شد. در پنج سالهی نخست در کشور حدود 1500 شرکت بزرگ احداث و ابزارها و ماشین آلات جدید مانند هواپیما، اتومبیل، ماشین آلات کشاورزی و صنعتی ساخته شدند.در نتیجهی این اقدامات اتحاد جماهیر شوروی تا سال 1941 م. به زیرساختهای صنعتی قدرتمندی دست یافت، که بدون آن تامین سلاح ارتش سرخ در جنگ کبیر میهنی* غیرممکن بود. اراده و استقامت آهنین استالین در پیروزی مردم شوروی در جنگ بزرگ میهنی نقشی عظیم ایفا کرد. وی حتی در خطرناک ترین لحظه ، هنگامی که در پاییز 1941م. (1320ش.) آلمانها به مسکو نزدیک شدند، مسکو را ترک نکرد. درسالهای پس از جنگ، سخنرانی چرچیل ، پایه و اساس \"جنگ سرد\" بین غرب و شرق را ایجاد کرد. اتحاد جماهیر شوروی* به این به خوبی پاسخ داد و در عرض چند سال، نه تنها اقتصاد ملی نابود شده توسط جنگ را بازیابی کرد، بلکه پایه های موشک هسته ای را نیز پایه گذاری کرد، که در دهه آینده دستیابی به اهداف نظامی را ممکن ساخت. استالین در 5 مارس 1953 (1332ش.) درگذشت. متن کامل گزارش پس از مرگ نیز از طریق رادیو پخش شد تا نشان دهد ، علیرغم \"ماهیت برگشت ناپذیر بیماری\" ، هرگونه اقدام ممکن انجام شده است. (در مورد مرگ استالین هنوز شک و شبهه هایی وجود دارد و برخی مرگ اورا طبیعی نمی دانند و معتقدند که اتحاد چهارنفره مالنکف، بریا، خروشچف و بولگانین او را به قتل رسانده اند). ابتدا جسد مومیایی شدهی وی را درکنار لنین به خاک سپرده بودند اما بلافاصله بعد از پایان کنگره بیست و دوم حزب کمونیست شوروی، یعنی روز اول نوامبر 1961 (1340ش.)، جسد مومیائی شده ی استالین را از مقبره لنین بیرون کشیدند و در گوشه ای در پای دیوار کرملین دفن کردند و مقبره لنین هم که آرامگاه لنین-استالین نام گذاری شده بود دوباره به همان نام سابق یعنی آرامگاه لنین خوانده شد. مجسمه های استالین را هم از مسکو و شهرهای دیگر برداشتند و اسامی شهرها و موسساتی که به نام استالین خوانده می شد تغییر یافت.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(74, 68, '71. Тильзи́тский мирный договор', NULL, '1807', '1186', '', NULL, 'پیمان تیلسیت\r\n\r\nمعاهدهای است که بین الکساندر اول* و ناپلئون در سال 1807 م. (1186ش.) بسته شد. طبق این معاهده فرانسه و روسیه متعهد شدند که از یکدیگر در برابر کشور سوم حمایت کنند و با بسته شدن این پیمان عملا فرانسه معاهدهی فین کن اشتاین را که طبق آن متعهد به حمایت نظامی از ایران بود و کمتر از سه ماه قبل از آن تاریخ امضا شده بود زیر پا گذاشت.\r\n\r\n72. Туркманча́йский ми́рный догово́р', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(75, 69, '', NULL, '1828', '1206', 'عهدنامه ترکمانچای', NULL, 'یکی از مهم ترین عهدنامه های دولت ایران و روسیه که در تاریخ 21 فوریه 1828 (2 اسفند 1206) امضا شد و به دومین جنگ ایران روسیه (1826-1828م.) پایان داد. نمایندگان ایران برای امضای این عهدنامه میرزا ابوالحسن خان شیرازی و اللهیارخان آصفالدوله و از سوی امپراتور روسیه ایوان پاسکویچ بودند. طبق این قرارداد سه ایالت ایروان، نخجوان و بخشهای دیگری از تالش به تصرف روسها درآمد و حاکمیت ایران بر دریای خزر محدودترشد و ایران به ناچار کاپیتولاسیون را پذیرفت.\r\n\r\nمفاد عهدنامه\r\n\r\nدولت ایران علاوه بر مناطقی که طی عهدنامه گلستان به روسیه واگذار کرده بود مناطق ایروان، نخجوان، اردوباد و بخشی از دشت مغان را به روسیه واگذار کرد و از قله آرارات تا نهر آستارا به عنوان منطقه مرزی مشخص شد.\r\n\r\nدولت روسیه اجازه یافت در هر نقطه ایران که صلاح بداند کنسول و تاجر بفرستند و همچنین تعرفه کالاهای وارداتی روسی به ایران تنها 5 درصد تعیین شد؛\r\n\r\nآزادی عبور و مرور کشتی های تجاری روس و دادن حق انحصاری به کشتی های جنگی روسیه برای تردد در دریاچه خزر، همچنین ایران از کشتی رانی در این دریاچه محروم شد؛\r\n\r\nپرداخت ده کرور (5 میلیون تومان) به صورت اقساطی از سوی ایران به روسیه به عنوان غرامت جنگی؛\r\n\r\nحمایت روسیه از ولیعهدی عباس میرزا؛\r\n\r\nمبادله اسرای دو طرف در عرض 4 ماه (این بند اندکی بعد از ترکمنچای دردسر ساز شد) ؛\r\n\r\nاعطای حق قضاوت کنسولی یا کاپیتالاسیون؛\r\n\r\nهمچنین تمامی خوانین آذربایجان که بر ضد دولت ایران شورش کرده بودند عفو شدند.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(76, 70, '73. Хрущёв Ники́та Серге́евич', NULL, '1894-1971', NULL, '', NULL, '[1971-1894] نیکیتا سرگیویچ خروشچف\r\n\r\nنیکیتا سرگیویچ خروشچف سیاستمدار مشهورشوروی است که دوران رهبری او را دوران \" ذوب یخها\" نامیده اند. وی در سال 1918م. (1297 ش.) به بلشویکها* پیوست و در جنگ داخلی شرکت کرد. پس از 2 سال از مدرسه حزب کمونیست فارغ التحصیل شد و در رویدادهای نظامی درگرجستان شرکت داشت. او در 7 سپتامبر 1953 (1332ش.) به عنوان دبیر اول کمیته مرکزی حزب بلشویک* انتخاب شد و در سال 1956م. (1335ش.) پس از تشکیل بیستمین کنگرهی حزب کمونیست رسما حکومت خود را بر شوروی آغاز کرد. او در آغاز گزارشی از حکومت استالین* و جنایاتش ارائه داد، درحالیکه از ارائه گزارش فعالیتهایی که خود در آن دست داشت، خودداری کرد. خروشچف* 14 سال در دستگاه حکومتی استالین فعالیت کرده بود و طبق نظرمفسران قطعا بسیار متملق بوده است که توانسته است از سوءظن استالین* در امان بماند. پس از مرگ استالین گروه 4 نفرهی مالنکف، بریا، خروشچف و بولگانین که در روزهای آخر در کنار استالین بودند (و براساس برخی از منابع تاریخی در توطئهی قتل وی نیز مشارکت داشتند) به تقسیم وظایف پرداختند و مالنکف سمت دبیراولی حزب کمونیست را برعهده گرفت و دیگران نیز وزارتخانهها را در دست گرفتند، در این میان خروشچف بود که عهدهدار هیچ مسئولیتی نشد و پس از مدت کوتاهی که مالنکف از سمت دبیر اولی استعفا داد، ابتدا به صورت موقت در جای وی نشست و سپس در کنگرهی بیستم رسما به این سمت برگزیده شد. زمان حکومت خروشچف با موفقیتهای علمی و صنعتی بسیاری برای شوروی همراه بود. در سال 1957م. (1336ش.) شوروی نخستین موشکهای قاره پیمای خود را با موفقیت آزمایش کرد و\r\n\r\nدر ماه اکتبر همین سال نخستین قمر مصنوعی شوروی به نام «اسپوتنیک» با یکی از همین موشکهای نیرومند به فضا پرتاب گردید. وی در 27مارس 1958 (1338ش.) به عنوان رئیس شورای وزیران اتحاد جماهیر شوروی منصوب شد. او بازیگر برجسته ای در صحنه سیاست خارجی بود و چندین بار توانست ابتکار عمل برای خلع سلاح همزمان با ایالات متحده و پایان آزمایشهای تسلیحات هسته ای را به دست بگیرد. در سال 1955م. (1334 ش.) وی در ژنو و با آیزنهاور ملاقات کرد. از 15 تا 27 سپتامبر ، وی از ایالات متحده دیدن، و در مجمع عمومی سازمان ملل سخنرانی کرد. سخنرانی روشن و احساسی او در تاریخ جهان ثبت شد. در 4 ژوئن 1961 (1340 ش.) ، خروشچف با جان اف کندی ملاقات کرد. این اولین و تنها دیدار دو رهبر بود. در دوران حکومت خروشچف به شدت به سمت حمایت از مصرف کننده متمایل شد و به واسطهی ناتوانی حکومت در تامین منابع مالی لازم جهت تحقق وعدهها و پرداخت بدهیهای خود، بیشتر شهروندان پس انداز خود را از دست دادند. از سال 1959م. (1338ش.) جهت تحقق وعدههای حکومت در راستای سه برابر کردن تولید گوشت، افرادی که در روستاها زندگی میکردند از نگهداری دام منع شدند و دولت احشام شخصی را خریداری کرد. اما در ادامه ناتوانی حکومت در دستیابی به این هدف، علی رغم فشار زیادی که به کشاورزان و دامداران وارد شده بود، به نارضایتی عمومی و امتناع از کار بر روی زمین های اشتراکی وکاهش 50 درصدی تولید غلات انجامید. تشکیل کنگرهی بیست و دوم حزب کمونیست شوروی در اواخر سال 1961م. (1340ش.) نقطهی اوج قدرت و موفقیت دوران حکومت خروشچف بر شوروی بشمار می آید، زیرا چندی پس از پایان کنگره دوران افول قدرت او آغاز میشود و این افول در طول سالهای 1962م. و 1963م. (1342-1341ش.) ادامه مییابد. طی این دوسال شوروی همچنان در مسابقهی تسخیر فضا و تولید موشکهای قارهپیما پیشتاز است، ولی از نظر داخلی شکست طرحهای توسعهی کشاورزی و ادامهی اختلافات مسلکی با چین، و از نظر سیاست خارجی، بحران روابط آمریکا و شوروی بر سرکوبا و عقب نشینی خروشچف، موقعیت او را روبه روز بیشتر تضعیف می کند. درنهایت با گزارش سوسولف درکنگرهی حزب خروشچف کنارگذاشته شده و برژنف به عنوان دبیراول حزب انتخاب میشود. پس از برکناری از قدرت خروشچف مدتی را در بازنشستگی زندگی کرد و در 11 سپتامبر 1971 (22 مهر 1343) درگذشت. وی در قبرستان ناوادویچیهی شهر مسکو به خاک سپرده شده است.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(77, 71, '74. Царе́вна', NULL, NULL, NULL, 'تزاردخت', NULL, 'اصطلاحی که برای خطاب دختر تزار استفاده می شود.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(78, 72, '75. Цари́ца', NULL, NULL, NULL, 'تزارینا', NULL, 'اصطلاحی که برای خطاب به تزارهای مونث و یا همسر تزار استفاده می شود', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(79, 73, '76. Царь', NULL, NULL, NULL, 'تزار', NULL, 'اصطلاح تزار برای خطاب به پادشاههای روسیه از زمان ایوان مخوف تا زمان پترکبیر مورد استفاده بوده است. از زمان پترکبیرکه عنوان امپراتوری برای روسیه در نظرگرفته شد،کلمهی امپراتور جایگزین تزار شد،گرچه در بین عامه مردم کلمهی تزار همچنان مورد استفاده قرار میگرفت. وجه تمایز تزار از مابقی سردمداران حکومت های فرد محور (شاه، سلطان، امیر و ...) جنبهی تا حدی مذهبی وی و نفی مطلق گرایی و تمایل به تنظیم دقیق قوانین و چارچوب های دولت بر اساس جهان بینی مردم است. این ایده برای درک یکی از اصول اصلی تمدن روسیه بسیار مهم است. خودکامگی همواره در سنت مردم روسیه مذموم بوده است. بر این اساس تزار در امور مردم جامعه و دهقانان تا زمانیکه به تهدید علیه حکومت تهدید نشوند دخالت نمیکند.\r\n\r\nСр. импера́тор, мона́рх, коро́ль', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(80, 74, '77. Цициа́нов, Па́вел Дмитре́евич', NULL, '1754-1806', NULL, '', NULL, '[1133-1184] پاول دمیتریویچ سیسیانُف\r\n\r\nژنرال پاول دمیتریویچ سیسیانف فرمانده گرجی تبار نیروهای پیاده نظام روسی است. او از سال 1786م. (1164ش.) به عنوان فرمانده در جنگ ترکیه و روسیه، در سال 1794م. (1174ش.) در قیام لهستان و در سال 1796 م. (1176ش.) در جنگ ایران و روسیه به عنوان دستیار ژنرال زوبُف شرکت داشت. وی در سال 1802 م. (1180ش.) به عنوان استاندار آستراخان انتخاب شد و در سال 1803م. (1181ش.) به دستور الکساندر اول *به منظور پس گرفتن قفقاز از ایران، روانهی این منطقه شد و این مساله باعث شعله ور شدن آتش جنگهای ده سالهی ایران و روسیه شد. او در سال 1804 م. (1182ش.) خانات گنجه و چند ایالت گرجستان را به روسیه اضافه کرد. در طول جنگهای ایران و روسیه (1804-1813م.) (1182- 1191 ش.)در سالهای 1804-1805م. (1182-1183ش.) حملات عباس میرزا* را دفع و چندین شکست را به ارتش ایران تحمیل کرد و خانات شکی و قرهباغ را به روسیه اضافه کرد. وی برای فتح مناطق مختلف قفقاز ابتدا کشتار فراوانی را به راه میانداخت و سپس با مذاکره و دادن رشوه به خانهای این مناطق آنها را به تسلیم شدن وگشودن درهای شهر ترغیب میکرد. در یکی از همین مذاکرات که به دعوت حسین قلی خان (برای پرداخت رشوه) ، خان باکوکه در آن زمان از توابع ایران بود، انجام شد، به قتل رسید. حسین قلی خان و اطرافیانش که از جنگها و خونریزیهای او ناراحت بودند، سیسیانوف را به این منطقه دعوت کرده و در فرصتی مناسب او و سربازانش را گلوله باران کردند و سر وی را برای فتحعلی شاه به تهران فرستادند.\r\n\r\nراهنمای فارسی معادلها به همراه ضبط دیگر آنها\r\n\r\nКак уже было сказано, адресаты этого словаря представляет собой некоторые группы в том числе, персоязычные историки и исследователи, которые не знают русский язык, при этом в указателе словаря существует словарные статьи по алфавитному порядку с их транскрипцией с персидскими алфавитами, что бы они могут использовать эти информации в своих исследованиях.', NULL, NULL, NULL, NULL, '2026-03-15 17:40:25'),
(81, 1, 'Аббас Мирза', NULL, '1789-1833', NULL, '', NULL, 'عباس میرزا [1212-1168]\r\n\r\nعباس میرزا فرزند فتحعلی شاه قاجارو فرماندهی سپاه ایران در جنگهای دهسالهی ایران و روسیه است. فتحعلی شاه در سال دوم سلطنت خود یعنی در سال 1178 ش. عباس میرزا را که در آن زمان ده ساله بود، ولیعهد خود کرد و نایب السلطنه لقب داد. شهرت نام وی به علت مجاهدتهای او در جنگهای ایران و روسیه است. در اواخر سال 1803 م. (1182ش.) روسها به ایروان حمله کردند و عباس میرزا نایب السلطنه که در آن زمان فرمانروای آذربایجان بود، به منظور مقابله با روسها راهی ایروان شد. عباس میرزای شانزده ساله به مدت ده سال در برابر نیروهای روس مقاومت کرد. در طول این ده سال روسها چندین سردار عوض کردند و به پشتیبانی لشکرخود فرستادند. ازجملهی آنها می توان به سیسیانُف* و یِرملُف* اشاره کرد و همچنین نبردهایی از جمله نبرد اصلاندوز، نبرد آچمزین، نبرد خانشین بین ایران و روسیه درگرفت و عهدنامههایی ازجمله گنجه*، رشت*، گلستان*، ترکمانچای* امضا شد . اما ضعف حکومت مرکزی و نیروهای نظامی باعث شدکه نهایتا این جنگها با امضای عهدنامه گلستان* به اتمام برسند. عباس میزرا قبل از مرگ پدر درگذشت و به سلطنت نرسید و پسرش محمد میرزا جانشین وی شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(82, 2, 'Ага Мир Фаттах Табатабаи', NULL, '1794-1853', NULL, '', NULL, '[1230-1172] آقامیرفتاح طباطبایی\r\n\r\nشخصیت سیاسی-مذهبی صاحبنامی که بهواسطهی خوش خدمتی به ارتش روسیه در تاریخ روابط ایران و روسیه مطرح شده است. وی فرزند میرزایوسف، عالمی محترم در تبریز بود که خاندانش اعتبار و نفوذ زیادی در آن شهر داشتند. در جریان محاصره تبریز توسط قوای روس، آقامیرفتاح 4 گروه شیعی تشکیل داد و به استقبال لشکر روس شتافت و درهای شهر را به روی ژنرال اریستُف گشود. این کار وی خیانت بزرگی محسوب شد و ضربهی بزرگی به حیثیت دولت قاجار زد. خوش خدمتیهای وی به دولت روسیه قبل و بعد از این واقعه باعث شد که اورا به تفلیس منتقل کنند و تحت حمایت مستقیم ژنرال پاسکویچ قرار بگیرد. روسها به آقا میرفتاح قول دادندکه املاک و داراییهای وی در ایران توسط سفیر روسیه در دربار قاجار حفاظت شود و مستمریای به میزان «سالانه دوهزار اشرفی» برایش مقررکردند. در خرداد 1207 آقا میرفتاح به عضویت نهادی نوبنیاد به نام کمیته قفقاز درآمد که قرار بود اطلاعات آماری اهالی مسلمان آن منطقه را گردآوری کند و تدابیری برای مدیریت امور آنان همنوا با سیاستهای اداری روسیه پیشنهادکند. چندی بعد آقامیرفتاح، طرح پیشنهادی خود راکه آراسته به موعظه ای در ترغیب مسلمانان برای تمکین به حکومت تزار بود، به فرمانروای قفقاز ارائه کرد. او در این طرح درکنار درخواستهای معین برای برقراری مستمری و دریافت خانه و ملک، برقراری مواجب و مستمری دولتی برای علمای موافق این طرح را نیز خواستار شده بود. افزون براین، خواستار آن شده بود که خود، مرجع نهایی و مطلق درمسائل دینی شیعیان قفقاز باشد و رابطه و مناسبات او با حکومت در یک چارچوب رسمی تدوین شود. پاسکویچ خواستههای آقامیرفتاح را پذیرفت و افزون برآن ملکی نیز در تفلیس به او اعطا کرد که در سالهای بعد به باغ مجتهد موسوم گشت. اماچندی بعد یعنی درسال 1210 ش. ژنرال پاسکویچ که پشتیبان اصلی آقامیرفتاح درحکومت روسی قفقاز بود، به لهستان اعزام شد و پس جانشینی بارون روزن تمامی مناسبات برهم ریخت تاجایی که آقامیرفتاح درخواست بازگشت به ایران را داد که از سوی دولت روسیه رد شد و در نهایت در سال 1220ش. به تبریز بازگشت.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(83, 3, 'Ага Мухаммед хан Каджар', NULL, '1741-1797', NULL, '', NULL, 'آغامحمد خان قاجار[1176-1120]\r\n\r\nمؤسس دودمان قاجاریه در ایران است. وی فرزند محمّدحسن خان رئیس طایفهی اشاقهباش بود. آنگونه که در تاریخ آمده است وی را اخته کرده بودند، اما بهدلیل ترس از آغامحمدخان هیچ مورخی به وضوح دلیل را ذکر نکرده است. از نظر برخی از تاریخ نگاران او بهدلیل ارتباط با زنان حرمسرای زندیه توسط عادلشاه اخته شده است. روایت دیگردلیل اخته شدن را مشکلات دشمنان با محمدحسنخان پدر او و رئیس ایل قاجار می دانند. وی تا قبل ازمرگ کریمخان در دربار زندیه اسیر بود و بلافاصله پس از مرگ او، به سمت تهران عظیمت کرده و در ورامین اعلام سلطنت کرد. پادشاهی خونین وی بر ایران همزمان با سطلنت تزار پاول اول* در روسیه بود. در آن زمان با وجود عقبنشینی ارتش روسیه از مناطق اشغالی ایران، آغامحمدخان برای گرفتن انتقام، دستور داد که تمامی اسرای روس تباری که در جریان فتح تفلیس به اسارت درآمده بودند قتل عام شوند و تمام روسهایی که در مناطق انزلی، بادکوبه و دربند ساکن شده بودند را به زنجیرکشیده و به تهران بفرستند. او در اسفند 1175 مصادف با فوریه 1797 لشگرکشی کرده و وارد قفقاز شد و در ساحل رود ارس اردو زد. طبق توافق با حاکم شوشی (شوشا) مبنی برعدم کشتار در آن شهر، شوشی را تسخیرکرد و در آنجا مستقرشد و خود را مهیای لشکرکشی به تفلیس کرد. آغامحمدخان درحالیکه در اوج قدرت خود برای حمله به تفلیس قرار داشت، در تاریخ 18 خرداد 1176 (8 ژوئن 1797 ) توسط دوتن از پیشخدمتان خود کشته شد. وی در هنگام مرگ 57 سال داشت و 18 سال بر ایران سلطنت کرده بود. اما برخی منابع دوران جنگهای آغامحمدخان را جزء سلطنت وی نمیدانند و از زمان تاجگذاری رسمی وی را پادشاه می دانند و این دوران را یکسال قلمداد می کنند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(84, 4, 'Алекса́ндр I', NULL, '1777-1825', '1204-1156', 'الکساندر اول', NULL, 'تزار الکساندر اول پادشاه روسیه و فرزند بزرگ پاول اول* بود. به حکومت رسیدن وی برابرشد با آغاز جنگهای دهساله ایران و روسیه. برای دولت او منطقهی قفقاز اهمیت استراتژیکی داشت، به همین خاطر تزار درسال 1803م. (1181ش.) ژنرال سیسیانُف*را با اختیارتام به منظور پسگرفتن قفقاز از ایران روانه آن منطقه کرد. در زمان سلطنت وی جنگ میان فرانسه و روسیه نیزدرگرفت،که درنهایت به دلیل تلفات بسیار زیاد نیروهای روسی، تزار الکساندر اول از ناپلئون تقاضای آتش بس کرد و در منطقه تیلسیت به دیدار امپراتور فرانسه رفت. امضای معاهدهی تیلسیت* درواقع مساوی شد باخیانت ناپلئون به ایران. در زمان سلطنت وی اصلاحات زیادی در روسیه صورت گرفت از جمله: انحلال پلیس مخفی، حذف ممنوعیت سفربه خارج، حذف فرایند سانسور کتابها و .... از جمله مهمترین اتفاقاتی که در دوران سلطنت وی در روسیه رخ داد جنگ میهنی* و پیروزی تاریخی ارتش روسیه بر قوای ناپلئون بوده است. وی پس از 24 سال سلطنت بر روسیه در سن 48 سالگی براثر بیماری درگذشت و برادرش نیکلای اول جانشین او شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(85, 5, 'Ба́рщина', NULL, NULL, NULL, 'بارشینا', NULL, 'بارشینا مالیاتی بود که به صورت کار پرداخت میشد. برای پرداخت بارشینا دهقان موظف بود که برای صاحب زمین کار کند، و این کار صرفا کار روی زمین کشاورزی نبود، ممکن بود کار در خانهی صاحب زمین نیز باشد. در برخی منابع آمده است که بارشینا سه روز در هفته بوده است، به طوریکه دهقان میتوانست سه روز دیگر را برای خود کار کند و یک روز را نیز به عبادت بپردازد. در دورهی سلطنت کاترین کبیر* تعداد روزهای بارشینا به بیش از سه روز افزایش یافت.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(86, 6, 'Большевики́', NULL, '1903-1991', '1309-1281', 'بلشویکها', NULL, 'پیروان بلشویسم- جریان سیاسی رادیکال چپ- که با سازش و تحمل مخالف هستند. مبانی نظری بلشویسم بر اساس مارکسیسم-لنینیسم و اصول ایدئولوژیکی سازمانی و تاکتیکی نوشته شده توسط لنین بنا شده است. بلشویسم به عنوان یک جریان سیاسی در سال 1903م. (1281ش.) در یازدهمین کنگره حزب کارگر سوسیال دموکرات روسیه در نتیجه اختلاف نظر شرکت کنندگان در کنگره در حل مشکلات نظریه و تاکتیکهای مبارزه سیاسی و همچنین عضویت در حزب به وجود آمد. رهبران گروههای تشکیل شده لنین* و مارتف بودند. لنین* و همفکرانش معتقد بودند که حزب باید سازمانی از انقلابیون حرفهای باشد که با قوانین سفت و سخت اداره شود وتابع دستگاههای حکومتی باشد و مخالفان آنها معتقد بودند که عضو حزب موظف است با حزب همکاری داشته باشد و\r\n\r\nتحت رهبری سازمان حزب کار کند. طرفداران لنین* اکثریت آرا را بدست آوردند و بُلشویک نامیده شدند و مخالفان آنها اقلیت یا منشویک* خوانده شدند. بلشویکها توجه ویژهای به تبلیغات داشتند و نظرات خود را از طریق مطبوعات حزبی به مردم منتقل میکردند. در اکتبر 1917 م. (1296ش.) بلشویکها در پتروگراد انقلاب اکتبر* را رهبری کردند، به همین دلیل در برخی از منابع از این انقلاب به عنوان قیام بلشویکها یاد میشود. از بهار سال 1917م. (1296ش.) نام این حزب تبدیل به حزب سوسیال دموکرات بلشویکی میشود. در دوران شوروی واژه ای تحت عنوان \" بلشویک قدیمی\" وجود داشت و به افرادی اطلاق میشد که قبل از سال 1917م. (1296ش.) به عضویت حزب درآمده بودند. کلمهی بلشویک در آن دوران معنی ای برابر با قهرمان داشت. همچنین مرسوم بود که بلشویکها را لنینیست یا لنینیستهای وفادار میخواندند. در روسیهی امروزی کلمه ی بلشویک تنها در نام یکی از احزاب رادیکال چپ یعنی حزب ملی بلشویک وجود دارد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(87, 7, 'Большо́й терро́р (Еж́овщина)', NULL, '1936-1938', NULL, '', NULL, 'تصفیهی خونین ]1317-1315[\r\n\r\nاصطلاحی است که به سرکوبها و کشتار سالهای 1936-1938م. اطلاق میشود. در این دوران طبق دستور استالین* تمامی افرادی که به گونهای مخالف حزب بودند محکوم به اعدام و یا حبس در اردوگاههای کاراجباری می شدند. به واسطهی این تصمیم بسیاری از افراد سیاسی مهم، دانشمندان و متخصصان و عامهی مردم پس از محکومیت در دادگاه های ساختگی کشته یا بازداشت میشدند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(88, 8, 'Бороди́нское сраже́ние', NULL, '1812', '1191', 'نبرد بارادینو', NULL, 'بارادینو (بورودینو) نبردی است که بین ارتش فرانسه و روسیه در منطقهی بارادینو در یکصد کیلومتری غرب مسکو درگرفت. طرفین تقریبا با نیروهای برابر وارد جنگ شدند: روسها به فرماندهی کوتوزُف* 132 هزار نفر با 624 توپ و فرانسویها 135 هزار نفر با 590 توپ،که در مجموع بیش از 70 هزار نفر از طرفین جان خود را از دست دادند. در روسیه بارادینو یک پیروزی روحیهبخش بر دشمن تلقی میشود. پس از این نبرد، علیرغم عقبنشینی روسیه و ورود فرانسویها به مسکو، ارتش ناپلئون نتوانست توانایی رزمی و روحیهی جنگندگی سابق خود را حفظ کند. انعکاس رویدادهای قهرمانانه مربوط به این نبرد را میتوان در بسیاری از آثار ادبی و هنری روسیه دید، مانند: رمان حماسی \"جنگ و صلح\" اثر لف نیکلایویچ تالستوی و شعر\"بارادینو\" اثر میخاییل یورییویچ لرمانتوف.\r\n\r\nСм. Оте́чественная война́', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(89, 9, 'Боя́р (боя́рин)', NULL, NULL, NULL, 'بزرگ-مالک (عمده -مالک)، درباری', NULL, 'کلمهای چند معنایی است که در برخی متون فارسی بویار ترجمه شده است. اما این کلمه در متون روسی در دوران مختلف بیان کننده مفاهیم مختلفی است که در ادامه به آنها اشاره می شود:\r\n\r\nبزرگ-مالک (عمده-مالک)\r\n\r\nیک زمیندار بزرگ که نمایندهی قشر بالای فئودالها در روس باستان بوده است. این افراد در مدیریت دولت، پس از حاکمان بزرگ، جایگاه دوم را به خود اختصاص میدادند و در دربار به امور اقتصادی و املاک حاکمان رسیدگی میکردند. آنها تابع حاکمان بزرگ بودند و خود نیز زیردستانی برای اداره امور داشتند.\r\n\r\nبایار\r\n\r\nدر دورهی تجزیهی فئودالی (قرنهای 11-15م.) با تضعیف قدرت حاکم ها، قدرت اقتصادی و نفوذ سیاسی بایارها افزایش یافت. در جمهوری فئودالی نوگاراد آنها در واقع بر ایالت ها حکومت میکردند. در قرن چهاردهم در زمان شکلگیری دولت متمرکز روسیه، اموال و امتیازات سیاسی بایارها به طور قابل توجهی محدود شد. در قرن 15تا 17م. با شکل گیری دومای بایارها (боярская дума ) آنها حق شرکت در جلسات رسمی دولتی و مشارکت در امور اصلی، اداری، قضایی و نظامی را بدست آوردند. البته در این دوران عنوان بایار نه به همهی ملاکان بلکه به کسانی که متعلق به خاندان های مشهوری بودند اطلاق میشد. در اواسط قرن شانزدهم، ایوان مخوف ضربهی ویژهای به قدرت اشراف و بایارها وارد کرد. در قرن 17م. در زمان پترکبیر آنها به عنوان یک طبقهی خاص با امتیازات اجتماعی و اقتصادی از بین رفتند اما لقب بایار تا قرن هجدهم در میان مردم برای خطاب به ملاکان و درباریان همچنان مورد استفاده قرار میگرفت.\r\n\r\nدرباریان\r\n\r\nدر قرن 18م. در کنار کلمات دیگری که برای اطلاق به افراد نزدیک به دربارکاربرد داشت. (تکرار جمله بالا)\r\n\r\nعالیجناب\r\n\r\nدر قرن 18م. این کلمه توسط افراد طبقات پایینتر جامعه برای خطاب قراردادن طبقات بالاتر استفاده میشد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(90, 10, '10. Вели́кая оте́чественная война́', NULL, '1941-1945', '1324-1320', 'جنگ کبیر میهنی', NULL, 'جنگ اتحاد جماهیرشوروی بر علیه آلمان فاشیست و متحدانش (مجارستان، ایتالیا، رومانی، اسلواکی، کرواسی، فنلاند و ژاپن). بخشی جدا نشدنی از جنگ جهانی دوم (1939-1945) است. از آنجاییکه از نظر زمانی و مکانی مقیاس بالاتری را نسبت به جنگ 1812 در برمی گرفت کلمهی کبیر به این جنگ اطلاق میشود. کلمهی میهنی از آن جهت انتخاب شده است که این جنگ در تاریخ روسیه از مهمترین جنگها بر سر آزادی و استقلال وطن به شمار میرود. جنگ در ساعت 4 بامداد 22 ژوئن 1941( 20 تیر 1320) آغاز شد. در زمان حمله آلمان ارتش عظیمی شامل 5.5 میلیون سرباز، تعداد زیادی تانک، هواپیما و سایرتجهیزات نظامی را در مرز اتحاد جماهیر شوروی سوسیالیستی* متمرکز کرده بود. در آن زمان ارتش سرخ فقط 2.9 میلیون سرباز در مناطق مرزی داشت و تجهیزات جنگی آنها 2 تا 3 برابرکمتراز آلمانها بود. اولین مرحلهی جنگ برای اتحاد جماهیر شوروی با خسارات سنگین ناشی از محاسبات غلط استراتژیک رهبری کشور همراه بود و این نکته ی قابل توجه نیز وجود دارد که بسیاری از فرماندهان با تجربه ارتش سرخ در زمان تصفیهی خونین* دشمن مردم اعلام شده و کشته شده بودند. اما پس از آن شکست، روسها موفق شدند در چندین نبرد از جمله نبرد مسکو، استالینگراد، لنینگراد، کورسک و دیگر حملات جنگی آلمانها را شکست دهند. همزمان با این پیروزیها در جبهه دوم در شمال فرانسه متحدان روسیه (انگلستان و آمریکا) پیروز شدند. جنگ در مرزهای شوروی در سال 1944م. به اتمام رسید. 9 می که مصادف با پیروزی ارتش روسیه بر آلمان نازی در جنگ جهانی دوم است، روز پیروزی* نامیده شده و یکی از بزرگترین جشنهای ملی-میهنی روسیه به شمار میرود. جنگ کبیر میهنی جان 27 میلیون نفر از نظامیان و شهروندان اتحاد جماهیر شوروی را گرفت. خسارت مادی ناشی از این جنگ بیش از یک سوم ثروت ملی کشور بود.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(91, 11, '11. Вели́кий Но́вгород', NULL, NULL, NULL, 'ولیکی نُوگاراد', NULL, 'نُوگاراد از قدیم الایام راه ارتباطی میان روسیه و کشورهای اروپای غربی بود. طبق وقایع نگاری ها در سال 862 م. (241ش.) اسلاوها از روریک* دعوت کردند که فرمانروایی آنها را برعهده بگیرد و این مساوی بود با آغاز سلسلهی روریکویچ* بر سرزمین روسیه (از قرن 9 تا قرن 16م.). در قرن دهم میلادی نُوگاراد تبدیل به یک شهر بزرگ تجاری و صنعتی زمان خود شد و در قرن 12م. موفق به تشکیل جمهوری بایاری (бояр→) شدند. پس از تشکیل این جمهوری قدرت به دست وِچه (مجلس شورای نُوگاراد) افتاد. جمهوری نُوگاراد حدود 300 سال فعالیت کرد. این شهر مهد نخستین تاریخ نگاریهای روسی بوده است که از قرن 11 تا 14م. به جای مانده است. در قرن 15 میلادی ایوان سوم نُوگاراد را به قلمرو مسکو اضافه کرد و این شهر را تبدیل به استان کرد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(92, 12, '12.Восста́ние декабри́стов', NULL, '1825', '1204', '', NULL, 'قیام دکابریستها\r\n\r\nدکابریستها (دسامبریستها) انقلابیونی هستندکه در سال 1825م. (1204ش.) علیه خودکامگی و زندگی ارباب رعیتی قیام کردند. وجه تسمیه این قیام رخ دادن آن در ماه دسامبر (به روسی دکابر) است. دکابریستها اکثرا از طبقات بالای جامعه بودند. آنها با ایدهی ساخت جامعهی دموکراتیک، حذف نظام ارباب رعیتی، برخورداری عموم مردم از حقوق شهروندی، آزادیهای مدنی (آزادی بیان، مطبوعات، مذهب و غیره) قیام کردند. پس از مرگ الکساندر اول مناقشات زیادی بر سر جانشینی وی درگرفت، چرا که الکساندر در وصیتنامه اش نیکلای برادر کوچک خود را به عنوان جانشین معرفی کرده بود ولی درباریان معتقد بودند که کنستانتین برادر دوم وارث تاج و تخت است. این درشرایطی بود که خود کنستانتین نیز علاقه ای به سلطنت نداشت. در نهایت طبق وصیت الکساندر اول نیکلای اول پادشاه شد و این مساله مهر تاییدی شد بر تصمیم شورش افسران ارتش مخالف او. (شورشی که به صورت همزمان در دو شهر سنت پترزبورگ و کییف آغاز شد. البته آنها در واقع به دنبال سلطنت کنستانتین نبودند، بلکه به دنبال رسیدن به حقوق شهروندی و پایان حکومت تزاری بودند). در روز 14 دسامبر 3 هزار سرباز به همراه 30 افسر ارتش در میدان سنات شهرسنت پترزبورگ جمع شدند ولی به دستور نیکلای اول* بر روی آنها آتش گشودند. از سوی دیگر اطلاعات شورشی که قرار بود به صورت همزمان در شهرکییف صورت گیرد، فاش شد و ظرف چند روز رهبران آن دستگیر شدند. در نتیجهی این قیام پنج نفر از رهبران را اعدام کردند و مابقی رهبران و 2.5 هزار سرباز به اردوگاههای کار اجباری سیبری تبعید شدند ضمن اینکه درجه نظامی افسران به سرباز تنزل یافت. همسران دکابریستها که در تاریخ روسیه \"دکابریستکا\" نامیده میشوند نیز به صورت داوطلبانه بههمراه آنها به سیبری عزیمت کردند و مشغول به کار اجباری شدند. دکابریستها در زمان الکساندر دوم مورد عفو قرار گرفتند و آزاد شدند. این واقعه در تاریخ و ادبیات روسیه انعکاس زیادی داشته است. از جمله: \" Арион-آریون\"، \" в сибирь- به سوی سیبری\" اثر پوشکین، \" русские женщины- زنان روسی\" اثر نیکراسوف و...', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(93, 13, 'Восста́ние Пугачёва', NULL, '1773', '1152', 'شورش پوگاچف', NULL, 'یکی از شورش های دهقانی دهه 1770 روسیه بوده است که به رهبری یلمان پوگاچف صورت گرفت. وی قزاقی بود که درکنار رودخانهی دُن درجنوب روسیه بزرگ شده بود. از زمان قتل پتر شوهر کاترین، در سال 1762م. (1114ش.)، شش مرد دیگر مدعی شده بودند که تزار هستند. هرکدام داستانی داشتند که چگونه به طور معجزه آسایی از مرگ نجات پیدا کرده اند. هفتمین نفر یلمان پوگاچف بود که در سپتامبر 1773م. (1152ش.) شورش خود را تنها با 80 نفر شروع کرد، اما به مرور دهقانان، مومنان قدیمی که به دنبال زنده کردن سنتهای خود بودند و غیرروسهایی که سرزمینشان به روسیه اضافه شده بود اما آنها هنوز فرمانروایی مسکو* را نپذیرفته بودند به حمایت از او پرداختند. سربازان پوگاچف دارای سازماندهی ضعیف و فاقد انضباط بودند. آنها در مسیر خود از یک روستا به روستای دیگر حمله می بردند، خانه هارا به آتش می کشیدند، به زنان تجاوز می کردند و مردم را به قتل می رساندند. دهقانان از بی رحمی هایی که او در مقابل اشراف داشت خوشحال بودند، اما امنیت خود را نیز در خطر می دیدند. کاترین سربازانش را برای فرونشاندن این شورش اعزام داشت و در سال 1774م. (1153ش.) موفق به سرکوب قیام پوگاچف شد. وی پس از دستگیری به مسکو* برده شده و به دستورکاترین *گردن زده شد. مرگ پوگاچف به اقدامات دولت برای سرکوب شورش پایان نداد. در میدان اصلی هر روستایی یک سکوی اعدام کارگذاشته شده بود. اعدام، شلاق و تبعید جزای هر گونه فعالیت شورشی بود و بردن نام پوگاچف ممنوع بود. سرکوب این ناآرامی اثربخش واقع شد و در 21 سال آخر سلطنت کاترین، تا هنگام مرگش در سال 1796م. (1175ش.) شورشها بسیار کم شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(94, 14, 'Временно́е прави́тельство', NULL, '1917', '1296-1295', '', NULL, 'دولت موقت\r\n\r\nبالاترین دستگاه قانونگذاری و اجرایی قدرت دولتی در روسیه بین انقلاب های فوریه و اکتبر* 1917. دولت موقت در روزهای انقلاب فوریه در جریان گفتگوی بین دومای دولتی پیشین و کمیتهی اجرایی پتروگراد به وجود آمد. در این جلسه کمیته اجرایی، دولت را در اختیار اعضای قدیمی دومای روسیه گذاشت و این درحالی بود که در حقیقت قدرت در دست کمیتهی اجرایی بود چرا که راه آهن،سربازان، کارگران و ... همه زیر نظر آن فعالیت می کردند. آنها با ارائه انبوهی از اصلاحات، قوانینی را برای درنظرگرفتن حقوق مدنی و شهروندی برای تمام افراد جامعه وضع کردند. اما این تصمیمات برای حل مشکلاتی که روسیه در آن روزها با آن دست به گریبان بود راه حلی نداشت. دولت موقت تمامی تبعیدیان سیاسی را آزاد کرد و این را میتوان یکی از بزرگترین اشتباهات آنها به شمار آورد، چرا که آنها به دنبال سرنگونی دولت موقت بودند. در آن زمان روسیه کماکان در جبهههای جنگ به نفع متحدانش می جنگید و کرنسکی وزارت جنگ را برعهده داشت. اما عملکرد وی نیز چندان بهتر از تزار* نبود و نهایتا به عقب نشینی یکم جولای ختم شد. نهایتا کار دولت موقت با انقلاب اکتبر* و حملهی نیروهای تروتسکی فرمانده ارتش سرخ به نیروهای کرنسکی در کاخ زمستانی به پایان رسید.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(95, 15, '15. Гла́сность', NULL, NULL, NULL, 'گلاسناست', NULL, 'گِلاسناست (آزادی بیان) اصطلاحی است که در زمان میخاییل گُرباچُف* در شوروی مطرح شد. در دوران پرسترُیکا* دولت به مردم و مطبوعات اجازهی انتقاد و آزادی بیان و ایده داد. آنها اجازه داشتند که از سیاستهای استالین* انتقاد کنند و سوء استفاده های رژیم کمونیستی از مردم که در دورههای قبل انجام شده بود را به گوش آنها برسانند. اما این انتقادها و افشاگریها نمیتوانست سیاستهای لنین* و گرباچف* را زیر سوال ببرد، به همین دلیل آنرا به سیاستی نیمه حقیقت تبدیل کرد، که بر اساس آن تنها انحرافها از ایدهی مارکسیست-لنینیسم محکوم میشد. گلاسناست و فعالیت مطبوعات باعث افزایش آگاهی بسیاری از شهروندان شوروی شد، آثار بسیاری از نویسندگان چاپ شد، کنفرانسهای سیاسی در تلوزیون پخش شد، همچنین گلاسناست باعث نفوذ و برجستگی شخصیتهای عمومی لیبرال شد و چند حزب همزمان در شوروی شروع به فعالیت کردند. در سال 1990 م. (1369ش.) بود که برای بازهی کوتاهی گلاسناست جای خود را به آزادی بیان داد، اما پس از مدتی رسانهها نیز وابسته به ساختارهایی شدند که بودجهی آنها را تامین میکردند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(96, 16, '16. Годуно́в, Бори́с Фео́дорович', NULL, '1552-1605', NULL, '', NULL, '[984-931] باریس فئوداراویچ گادونُف\r\n\r\nباریس فئوداراویچ گادونُف تزار و سیاستمدار برجسته روسی که از سال 1598 تا 1605م. بر روسیه حکومت کرد. او در یک خانوادهی ملاک به دنیا آمد. باریس گادونُف پس از مرگ پدرش توسط عمویش بزرگ شد و به عنوان یک نجیب زاده تحصیل کرد اما با کتاب مقدس آشنایی نداشت که در آن زمان این نا آشنایی نشانهی بی سوادی بود. وی به لطف حمایت عمویش به کرملین راه پیدا کرد و به همراه وارثان تزاری در دربار ایوان مخوف رشد کرد. او در سن 18 سالگی توانست تبدیل به سمت مسئول خواب تزار* دست پیدا کند و از زندگی شخصی تزار* مطلع گردد. این درحالی بود که خواهرش نیز با پسر دوم ایوان مخوف ازدواج کرد و خانوادهی گادونف توانسته بود به آرامی از نردبان سلسله مراتبی بالا رود. پس از مرگ ایوان مخوف در سال 1584م. (962ش.) پسرش فئودورکه از قدرت و توان کافی برای حکومت برخوردار نبود، به عنوان تزار انتخاب شد. به این ترتیب در دربار مبارزه شدیدی برای کسب عنوان مشاور اعظم تزارکه با توجه به شرایط قدرت واقعی حکومت را در دست میداشت، درگرفت. باریس گادونوف با استفاده از حیله گری و فریبکاری خود توانست به این سمت دست پیدا کند. در نتیجه، از سال 1585 م. (963ش.) در واقع او برکشور حکومت میکرد. گادونوف از همان زمان برای رسیدن به تاج و تخت پس از مرگ فئودور برنامه ریزی می کرد تنها مانعی که برای رسیدن به این هدف بر سر راه خود می دید، دیمیتری برادر ناتنی فئودور بود که به صورت اسرار آمیزی در سال 1591م.(969ش.) درگذشت. باریس گادونف متهم به مرگ او شد، اما کمیسیون ویژه ایجاد شده نتوانست دخالت وی در مرگ کودک را اثبات کند. در این دوره، فعالیتهای گادونوف با هدف تقویت همه جانبه دولت مداری انجام شد: اولین بار در روسیه اسقف اعظم انتخاب\r\n\r\nشد، ساختوساز شهرها و تاسیسات شهری گسترش یافت. باریس گادونف با پایان دادن به جنگ سه ساله روسیه و سوئد خود را یکتاسیسات شهری گسترش یافت. باریس گادونف با پایان دادن به جنگ سه ساله روسیه و سوئد خود را یک دیپلمات با استعداد در سیاست خارجی نشان داد. در همان زمان شهرهای روسیه که زمانی به تصرف سوئد در آمده بودند، بازگردانده شدند. در ژانویه 1598 م. (976ش.) آخرین تزار* خاندان روریکویچ*، فیودور ایوانوویچ، درگذشت وگادونف خود را تزار* خواند. در اولین گام او تمام تلاش خود را به سمت نزدیک شدن به غرب سوق داد، پزشکان، متخصصان، صنعتگران، دانشمندان،نظامیان و بازرگانان خارجی با دریافت حقوق بالا به دربار راه پیدا کردند و به تدریج فرهنگ اروپایی به روسیه نفوذ کرد. علی رغم تمام جنبههای مثبت حکومت وی، اما دوران دشواری* و قحطی زمان او را نمیتوان نادیده گرفت؛ دورانی که باعث مرگ میلیون ها نفر شهروند روسی شد و کنترل حکومت را از دست تزار* خارج کرد. موقعیت نامطلوب باریس گادونف با وضعیت سلامتی وی پیچیده شد: او که از بیماری سنگ مثانه و میگرن شدید رنج می برد، در آخرین روزهای زندگی خود به کسی اعتماد نداشت و بدگمانی زیادی نسبت به اطرافیان در وجودش شکل گرفته بود. در 13 آوریل 1605 (24 فروردین 984) او دچار سکته مغزی شد که در نهایت باعث مرگ وی گردید. در همان روزکمانداران همسر و پسرگادونف را خفه کردند و دخترش را به صومعه تبعید کردند. خانواده گادونف در صومعه وارسینفسک ، بدون مراسم تشییع جنازه (بسان افرادی که خودکشی کرده اند) دفن شدند.\r\n\r\n(اشاره به دیمیتری دروغین)- زندگی گادونف را پوشکین در نمایشنامه ای روایت کرده است.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(97, 17, '17. Горбачёв, Михаи́л Серге́евич', NULL, '1931', '1310', '', NULL, 'گُرباچُف میخاییل سرگِیویچ\r\n\r\nمیخاییل سرگِیویچ گُرباچُف متولد 2 مارس 1931 (1310 ش.) اولین و آخرین رئیس جمهور اتحاد جماهیر شوروی است. پرسترُیکا* یکی از وقایع دوران ریاست جمهوری وی است. او در خانوادهی دهقان به دنیا آمد و در جنگ جهانی دوم* پدر خود را از دست داد، در دوران تحصیلش هم در مزرعه کار میکرد و هم درس میخواند. میخاییل گرباچف در سن 19 سالگی با دریافت مدال نقرهی تحصیلی بدون کنکور وارد دانشگاه دولتی مسکو شد و در سال 1952م. (1930ش.) به عضویت حزب کمونیست شوروی درآمد. او پس از فارغ التحصیلی از دانشگاه در رشتهی حقوق فعالیت خود را با دادستانی استاوروپل ایالت زادگاهش شروع کرد و پس از آن به سمت دبیر اول حزب منصوب شد. در سال 1978 م. (1356 ش.) به عنوان دبیر کمیتهی مرکزی حزب کمونیست شوروی منصوب شد و در 1980م. (1358ش.) عضو دفتر سیاسی حزب شد. در سال 1985م. (1363ش.) پست دبیرکل کمیتهی مرکزی را دریافت کرد و نهایتا در 1990 (1369ش.) با حفظ سمت به عنوان رئیس جمهور اتحاد جماهیر شوروی* انتخاب شد. از وقایع مهم دوران وی می توان به این موارد اشاره کرد: پرسترُیکا و گلاسناست، انتخاب یلتسین به عنوان دبیر اول حزب در مسکو*، معرفی تعاونیها و برداشته شدن\r\n\r\nمحدودیت های مبادلات ارزی، دستور اجرای تظاهرات روز کارگر 1 می 1986 (1385ش.) در مینسک و کییف* علی رغم آلودگی هسته ای ناشی از فاجعهی چرنوبیل، مخالفت علنی با استقلال لیتوانی، لتونی و استونی و تلاش برای کاهش تشنجها و سرکوب تظاهرات در گرجستان، گردهمایی جوانان در قزاقستان و درگیریهای به وجود آمده در منطقهی قرهباغ. سالهای زندگی و ریاست اولین رئیس جمهور اتحاد جماهیر شوروی با ناکامیهای زیادی همراه بود: محصولات به سرعت از فروشگاهها ناپدید میشدند، سیستم جیره بندی برای انواع مواد غذایی معرفی شد و ابر تورم نتیجه ی این فرایند بود. بدهیهای خارجی دولت گورباچف از 31.1 میلیارد دلار به 70.3 میلیارد دلار رسید. در حوزهی سیاست خارجی او تلاش بسیاری برای برقراری ارتباط با کشورهای غربی داشت و در تلاش برای بهبود روابط با ایالات متحده، تصمیم گرفت هزینههای نظامی را کاهش دهد. در دوران او پیمان ورشو لغو شد و نیروهای روسیه از افغانستان خارج شدند. به گفتهی مورخان همهی این اتفاق ها منجر به تزلزل اتحاد جماهیر شوروی* و پایان جنگ سرد شد و به فروپاشی اولیهی شوروی کمک کرد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(98, 18, '18. Гражда́нская война́', NULL, '1922', '1296', 'جنگ داخلی', NULL, 'جنگ داخلی یا جنگ شهروندی اصطلاحی است که به شورش بلشویکها* علیه دولت موقت* اطلاق میشود. در تاریخ 7 نوامبر 1917 (16 آبان 1296) نیروهای ارتش سرخ بلشویکها* علیه دولت موقت* که درکاخ زمستانی در سنت پترزبوگ مستقر شده بود، شورش کردند و به آنها حملهور شدند. نخست وزیر وقت دولت موقت* الکساندرکِرِنسکی از شهرگریخت و بلشویکها* توانستندکاخ را تسخیر کنند. بروز این جنگ در نهایت به وقوع انقلاب اکتبر* و سرنگونی دولت موقت* انجامید. سپس مجلسی تشکیل شدکه نمایندگان احزاب مختلف از جمله بلشویکها*، منشویکها* و انقلابیون سوسیالیست در آن شرکت داشتند و نهایتا پس از مجادلات طولانی بیانهای مبنی بر عزل دولت و دستگیری\r\n\r\nوزرای آن صادر شد و لنین*به عنوان رهبر رژیم جدید رسما قدرت را در دست گرفت.\r\n\r\nجنگ داخلی (انقلاب شهروندی سال های 1917 -1922، یک مبارزهی مسلحانه برسر قدرت بین نمایندگان طبقات مختلف گروههای اجتماعی امپراتوری روسیه سابق، که پس از به دست گرفتن قدرت توسط بلشویکها در جریان انقلاب اکتبر آغاز شد. قدرتهای خارجی نیز در مبارزات سیاسی داخلی روسیه مداخله کردند. پس از خروج واقعی روسیه از جنگ جهانی اول که توسط بلشویکها انجام شد، نیروهای آلمانی و اتریش-مجارستان در فوریه سال 1918م. بخشهایی از اوکراین، بلاروس، کشورهای بالتیک و جنوب روسیه را اشغال کردند که نهایتا با صلح برست در ماه می سال 1918 م. به پایان رسید. در مارس 1918 م. نیروهای انگلیسی-فراپکو- آمریکایی در مورمانسک فرود آمدند. در آوریل- نیروهای ژاپنی در ولادی واستوک، در ماه می 1918 م. سپاه چک اسلواکی قیام کرد. تا تابستان 1918م. سه چهارم خاک کشور از گروهها و دولتهایی تشکیل شده بود که مخالف بلشویک بودند. در همین زمان بود که دولت شوروی شروع به تشکیل ارتش سرخ کرد. در نیمهی دوم سال 1918م.، ارتش سرخ اولین پیروزیهای خود را در جبههی شرقی به دست آورد و منطقهی ولگا و بخشی از اورال را اشغال کرد. پس از شکست آلمان در جنگ جهانی اول و سقوط سلطنت آلمان در جریان انقلاب نوامبر 1918، دولت شوروی معاهده ی برست- لیتوفسک را لغو کرد و سرزمینهای اوکراین و بلاروس آزاد شدند. با این حال سیاست کمونیست جنگی و نسل کشی قزاقها این فرصت را به مخالفان کمونیست داد که در مناطق مختلف ارتشهای متعددی تشکیل دهند و تهاجم گستردهای را علیه جمهوری شوروی آغاز کنند. با این وجود ارتش سرخ موفق شد که در طول ماه مارس تا می سال 1991 م. نیروهای گارد سفید را شکست دهد و در ماه آپریل تا آگوست سال 1919م. مداخله جویان، نیروهای خود را از جنوب اوکراین، کریمه، باکو و آسیای مرکزی تخلیه کردند. در پایین سال 1919 م. ارتش یودینیچ سرانجام در نزدیکی پتراگراد شکست خورد. در آغاز سال 1920 م. شمال و سواحل دریای خزر اشغال شد. در سال 1921-1922 م. قیام های ضد بلشویکی در کرونشتات، تامبووشچینا، در تعدادی از مناطق اوکراین سرکوب شد.\r\n\r\nمراکز مداخله جویان و گارد سفید در آسیای مرکزی و خاوردور از بین رفت. و در نهایت می توان گفت که ارتش سرخ یعنی بلشویکها پیروز این میدان شدند و توانستند بر دشمنان داخلی و خارجی فائق آیند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(99, 19, '19. Грибое́дов, Алекса́ндр Серге́евич', NULL, '1790-1979', NULL, '', NULL, '[1207-1168] الکساندر سرگیویچ گریبایدُف\r\n\r\nالکساندر سرگیویچ گریبایدُف شاعر، موسیقی دان، نمایشنامه نویس و دیپلمات درخشان روسی است. او 4 ژانویه 1790 (طبق برخی منابع ، 1795) در خانواده یک سرگرد بازنشسته در مسکو متولد شد. زندگینامه وی پر از راز و رمز است و حتی تاریخ دقیق تولد او نیز مشخص نیست. پدر وی فردی بیسواد بود و بچهها توسط مادرشان که یک پیانیست مشهور بود، بزرگ شدند.گریبایدف در دوران کودکی به لطف مادرش تحصیلات خوبی در خانه دریافت کرد و چندین زبان خارجی میدانست. او در سال 1802 م. (1180ش.) وارد مدرسه شبانه روزی دانشگاه مسکو* شد و به دلیل موفقیتهای فراوان تحصیلی جوایز فراوانی را دریافت کرد. در دوران دانشجویی به ادبیات روی آورد و همیشه در جلسات ادبی شرکت میکرد. در همان زمان اولین آثارگریبایدف نوشته شد. در سال 1812 م. (1190ش.) با شروع جنگ میهنی، زندگی گریبایدف بسیار تغییر کرد. او به عضویت هنگ کنت سالتیکُف درآمد اما نتوانست در جنگها شرکت کند و بازنشسته شد. در سال 1817م. (1195ش.) به خدمت کالج امور خارجه ایالت سن پترزبورگ* درآمد. علاقه به ادبیات و تئاتر، گریبایدف را به بسیاری از افراد مشهور نزدیک کرد. فتنهها و شایعات مربوط به جامعه اشرافی این دوره از زندگی وی را تیره و تار کرد. وضعیت متزلزل مالی نویسنده را مجبور به ترک خدمت کرد. از سال 1818 م. (1196ش.) الکساندرسرگییویچ گریبایدف به عنوان منشی(دبیر) سفارت ایران انتخاب شد و همزمان زبانها و ادبیات مربوط به فرهنگ شرق را مطالعه میکرد. وی به عنوان یکی از اعضای اعزامی به ایران در سال 1819م.(1197ش.) به خدمت در تبریز ادامه داد. برای مذاکرات موفق با ایرانیان (وی مسئول تدوین قرارداد ترکمنچای بود)، که در نتیجه آنها موفق شدند سربازان اسیر روسی را آزاد کنند، پاداشی به او اهدا شد. دیپلمات بودن مانع از نویسندگی او نمی شد، در همین زمان بود که اولین صفحات کمدی جاودانه \"وای از عقل\" نوشته شد. وی به دلیل مشارکت در قیام دکابریستها به شش ماه زندان محکوم شد. شکست قیام دکابریستها و سرنوشت غم انگیز دوستان تاثیر مخربی بر روحیهی گریبایدف گذاشت. او مرگ خود را پیش بینی کرده و دائماً در مورد آن صحبت میکرد. او برای بار دوم در سال 1829م.(1207ش.) به عنوان وزیرمختارروسیه در ایران انتخاب شد. اقدامات جنجال برانگیز او مخصوصا فشارها برای آزاد کردن زنهای گرجی که حال مسلمان شده بودند و در ایران ازدواج کرده بودند و فشارهایی در راستای گرفتن غرامت جنگی از ایران که خارج از توان دولت فتحعلی شاه بود خشم برخی از مردم را برانگیخت و همین مسئله باعث قتل او در تاریخ 30 ژانویه 1829م. شد. در نتیجهی این قتل دولت فتحعلی شاه برای جلوگیری از جنگ بین دو کشور غرامات و هدایای فراوانی را به دولت روسیه هدیه داد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(100, 20, '13. Гюлиста́нский ми́рный догово́р', NULL, '1801', '1179', '', NULL, 'عهدنامه گلستان\r\n\r\nالحاق گرجستان به روسیه در سال 1801 م. (1179ش.) و گسترش نفوذ روسیه در قفقاز باعث تشدید روابط بین روسیه و ایران شد. ایران با تکیه بر حمایت انگلستان و فرانسه، که به دنبال تقویت نفوذ خود در شرق بودند و با تکیه بر این واقعیت که نیروهای روسیه درگیر مبارزه با فرانسه هستند، در سال 1804م. (1182ش.) جنگی را علیه روسیه آغاز کرد. علیرغم این واقعیت که ایران از انگلستان و فرانسه یارانه های پولی و سلاح های زیادی دریافت کرد، روسیه پیروز جنگ 1813-1804م. بود. در 12 اکتبر 1813 در روستای گلستان (قره باغ) پیمان صلح گلستان بین روسیه و ایران امضا شد. این پیمان به امضای فرمانده کل نیروهای روسیه در قفقاز و گرجستان ، ژنرال راتیشف و میرزا عبدالحسن خان مشاور امور سری دربار ایران رسید.\r\n\r\nمفاد عهدنامه گلستان\r\n\r\nپادشاه ایران ضمن ابراز دوستی با امپراتور روسیه تمامی ولایات قره باغ، گنجه، شکی، شیروان، خانات شکی و شیروان، قبه، دربند و ماکو، داغستان، باکو، ایالات های شرقی گرجستان یعنی کاختی و کارتلی و هرجا از منطقه طالش که در تصرف دولت روسیه است به این کشور واگذار کرد.\r\n\r\nتردد کشتیهای تجاری و جنگی روسیه بر روی دریای خزر به طور کامل آزاد شد و هیچ کشوری (آن سال ها عملا کشوری به جز ایران و روسیه در حاشیه خزر وجود نداشت!) حق داشتن کشتی جنگی به جز روسیه در این دریاچه نداشت؛\r\n\r\nتمامی اسرای دو طرف صرف نظر از مذهبشان و یا حتی فراری بودنشان میبایست به کشور خود بازگردند.\r\n\r\nتجار روس از پرداخت تمامی عواید گمرکی مربوط به صادرات و واردات اجناس به ایران معاف شدند (دریافت حقوق گمرکی از تجار خارجی از زمان شاه تهماسب صفوی برقرار شده بود و بیشتر این درآمد صرف نیروهای نظامی و ارتش ایران می شد)؛\r\n\r\nدولت روسیه تعهد کرد از سلطنت عباس میرزا و فرزندانش در ایران حمایت کند (این ماده از معاهده گلستان زمینه ساز نفوذ وحشتناک و تمام کمال روسیه در سالهای باقی مانده سلسله قاجار در ایران شد؛', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(101, 21, '21. Гянджи́нский догово́р', NULL, '1735', '1113', 'عهدنامه گنجه', NULL, 'این عهدنامه در تاریخ 10 مارس 1735( 19 اسفند 1113) در شهر گنجه بین ایران و روسیه امضا شده است. در آن زمان روسیه خود را برای جنگ با ترکیه آماده میکرد و علاقه مند به اتحاد با ایران بود. به همین دلیل دو استان دربند و باکو را که در دوره ی پترکبیر* تصرف کرده بود، به ایران پس داد و در جنگ با دولت عثمانی تبدیل به متحد ایران گردید.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(102, 22, '22. Де́нь побе́ды', NULL, NULL, NULL, 'روز پیروزی', NULL, 'جشن ملی که در روز 9 می برگزار می شود و در گفتار روزمره ی روس ها به \"9 می\" معروف است. این جشن در 8 می 1945 پایه گذاری شد، روز تسلیم آلمان نازی و پایان جنگ کبیر میهنی*. از آن زمان 9 می یکی از محبوب ترین جشن ها در روسیه، اکراین و بلاروس محسوب میشود. در فرهنگ روسیه این روز را روز زنده کردن یاد قهرمانانی که به خاطر آزادی و استقلال سرزمین مادری جنگیدند می دانند. مراسم با شکوه روز پیروزی با راهپیمایی صبحگاهی به سمت یادبودهای شهدا و سربازان گمنام کشته شده توسط آلمانی و تقدیم گل و تاج گل آغاز می شود. افرادی که در جنگ حضور داشتند، در این مکانها جمع میشوند. بسیاری از آنها با لباس نظامی قدیمی و با نشان و مدال روی سینه خود می آیند و فرزندان و نوههای خود را به همراه می آورند. روز 9 می در بیشتر مواقع یک روز بهاری گرم است و همین موضوع باعث می شود اکثر مردم از خانه هایشان بیرون بیایند و در خیابان های آذین بسته شده پیاده روی کنند و در جشن های خیابانی شرکت کنند و ترانه های ملی-میهنی بخوانند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02');
INSERT INTO `historical_terms` (`id`, `sort_index`, `headword_ru`, `stress`, `date_gregorian`, `date_solar`, `equivalent_fa`, `qr_code`, `interpretation`, `short`, `definition`, `history`, `image`, `created_at`) VALUES
(103, 23, 'Екатери́на II Алексе́евна (Вели́кая)', NULL, '1729-1796', NULL, '', NULL, '[1175-1108] کاترین دوم الکسِیونا (کبیر)\r\n\r\nکاترین کبیر یکی از شهبانوهای بزرگ و مشهور روسیه است. او که دختر یک نظامی آلمانی درباری بود در سن 15 سالگی به روسیه آورده و به عنوان همسر پتر سوم ولیعهد پترکبیر انتخاب شد. کاترین به سرعت زبان روسی را آموخت و با رسم و رسوم روسها آشنا شد. او به واسطهی علاقه زیاد به مطالعه به زبان های مختلف، دانش گسترده ای به دست آورد. در سال 1762 م. (1141 ش.) درباریان ناراضی از حکومت پتر سوم کودتا کردند، و با کشته شدن وی، کاترین بر تخت نشست. کاترین اصلاحاتی که پترکبیر آغاز کرده بود را ادامه داد و دگرگونیهای فراوانی را در روسیه به وجود آورد. در زمان سلطنت کاترین، قلمرو روسیه در غرب و جنوب به طور قابل توجهی افزایش یافت وکریمه و کل اوکراین به روسیه اضافه شدند. سه دشمن اصلی امپراتوری - ترکیه ، سوئد و لهستان - توسط ارتش و نیروی دریایی روسیه شکست خوردند. او اهمیت زیادی برای تحصیل و با سواد شدن جامعه قائل بود و عقیده داشت که برای جلوگیری از جرم و جنایت باید روشنگری در بین مردم گسترش یابد و مطمئن ترین راه برای بهتر شدن مردم تربیت صحیح کودکان است. در زمان کاترین مدارس جدیدی افتتاح شد، کارخانهها و کارگاه های جدید شروع به کار کردند، از متخصصان حوزه های مختلف دانش و صنایع دستی برای کار در روسیه دعوت شد.کاترین از نظر زندگی شخصی بی عیب و نقص نبود، اما او در اطراف خود افراد با استعدادی را جمع کرده بود،که کارهای مفید زیادی برای روسیه انجام داده بودند.کاترین در زمان به قدرت رسیدن وضعیت روسیه را اینگونه ارزیابی کرد: وضعیت مالی رو به وخامت است، ارتش 3 ماه حقوق نگرفته است و وزارت جنگ غرق در بدهی است ، تجارت رو به افول است زیرا بسیاری ازشاخههای آن به صورت انحصاری واگذار شده است، در اقتصاد ایالتی نظام درستی وجود ندارد، مبلغان مذهبی از اینکه زمینهایشان را گرفتهاند، ناراضیاند و قوانین تنها درصورتی اجرا میشوند که به نفع افراد مهم باشند.(دکترگلکار: قابل حذف)\r\n\r\nاو اهداف خود را به شرح ذیل تنظیم کرد:1) آموزش افراد جامعه؛ 2) ایجاد نظم در ایالتها و لزوم اجرای قوانین و مقررات یکسان؛ 3) تشکیل نیروی پلیس خوب و دقیق در ایالتها؛ 4) توسعهی دولت و شکوفایی بخشهای مختلف؛ 5) ایجاد دولتی که در انجام امور داخلی خود سختگیر و در عین حال برای کشورهای همسایه قابل احترام است.\r\n\r\nروسیه در طی 34 سال سلطنت کاترین دوران طلایی را گذراند و به شرایط ایده آل رسید. از جمله مهمترین دستاوردهای این دوران میتوان به موارد زیر اشاره کرد: 1) تقویت امپراتوری روسیه (به گفتهی هم عصران، امپراتوری روسیه به چنان نفوذ و قدرتی دست یافت که بدون اجازه آن در اروپا، حتی یک توپ نیز شلیک نمیشد)؛ 2) دو برابر شدن جمعیت این کشور (تقریباً از 19 به 36 میلیون نفر)؛ 3) ساخت 144شهر ؛ 3) چهاربرابرشدن خزانه داری دولت؛ 4) فراهم شدن امکان صادرات نان برای اولین بار؛ 5) چهار برابر شدن قلمرو روسیه با فتح کل ساحل دریای سیاه و الحاق داوطلبانهی اوستیا؛ 6) ساخت و توسعهی مدارس؛ 7) آغاز توسعه آموزش زنان و 8) تبدیل آکادمی علوم روسیه به یکی از برجسته ترین آکادمی های اروپا. اما زندگی سرف ها کماکان در زمان کاترین دچار مشکل بود. کاترین اشراف را بخاطر کشیدن کار بیش از حد از سرفهایشان که از عوامل اصلی شورشهای دهقانی بود، مورد انتقاد قرار میداد. ملکه در 6 نوامبر 1796 بر اثر سکته مغزی درگذشت. مقبرهی وی درکلیسای قلعهی پتروپاول شهر سنت پترزبورگ *واقع شده است. درگذشت وی با پایان عصر اصلاحات همراه بود و پس از آن برای شصت سال، حاکمان روسیه بیشتر به حفظ سنتها متعهد ماندند تا رویارویی با مشکلاتی که کشور را فقیر نگه می داشت.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(104, 24, 'Екатери́на Пе́рвая', NULL, '1684-1727', NULL, '[ 1163-1103 [ کاترین اول', NULL, 'کاترین اول امپراتیس روسیه پس از پترکبیر∗ بود. سرنوشت کاترین اول مانند داستانها و افسانهها درهاله ای از ابهام است، طوری که حتی به صورت قطعی نمیتوان گفت که فامیلی او چیست. تاریخ دانان میگویند که نام او مارتا اسکاورنسکایا یا وسلٌفسکایا بوده است. برخی میگویند او از خانواده ی بایارها بوده، و عده ای دیگر اورا به خانواده سرف ها نسبت میدهند. اما آنچه که مشخص است، خانواده کاترین از طاعون مرده اند و او در حالی که 5 سال داشت در خانه ای تنها درحال مردن از فرط گرسنگی بوده است که فردی مقدس (کشیش) وارد خانه میشود اورا میبیند و به خانه می برد، او به عنوان خدمتکار در خانهی آنها مشغول بود، تا اینکه پسر کشیش عاشق او میشودو خانواده ی او که با این وصلت مخالف بودند، اورا با یک افسر سوئدی به نام یوهان راب نامزد کردند. به زودی جنگ سوئد و روسیه شروع شد، همسر وی به جبهه جنگ سوئد رفت و مارتا اسیر شد.روزی یکی از اطرافیان پتر∗ اورا میبیند از او خوشش میآید و به دربار می آورد. روزی پتر مارتا را که همسر آشپز دربار بود را پتر میبیند و عاشق او میشود، وی درحالیکه آشپزبود دوفرزند از پتر داشت. پتر بسیار عاشق او بود و بارها در موقعیتهای مختلف درایت او به روسیه کمک کرده بود. پتر اورا یکاترینا نامید. او وپتر 9 فرزند داشتند که دو تن از آنها از امراض کودکی جان سالم بهدر برده و زنده ماندند: آنا و الیزابت. پس از مرگ پتر از سال 1725-1727م. او بر روسیه سلطنت کرد و پس از او نوه ی پتر، پتر دوم پادشاه شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(105, 25, '25. Ермо́лов, Алексе́й Петро́вич', NULL, '1777-1861', NULL, '', NULL, '[1240-1156] آلکسی پترُویچ یرملُف\r\n\r\nیرملف فرماندهی روسی در 4 ژوئن 1777 در مسکو* متولد شد. او از خانواده ی اشراف بود و دوران کودکی اش را با سرسختی های پدر که سعی می کرد عشق به وطن و وطن پرستی را در او بپروراند، پشت سرگذاشته بود به همین دلیل او از هفت سالگی حرفه ی نظامی گری را انتخاب کرد. او درطول تحصیل توانایی فوق العاده ای از خود نشان داد و در 17سالگی در اولین نبرد شرکت کرد. با وجود عناوین افتخاری و افتخاراتی که وی در جنگهای مختلف کسب کرده بود، اما پس از آنکه تزار* پاول اول*به سلطنت رسید، او را از خدمت اخراج و تبعید کرد. اما تزار الکساندر اول* او را از تبعید آزاد کرد و به سِمَت خود بازگرداند. وی در آن زمان مسئول توپخانه بود و نقش بسیار مهمی در دفاع از روسیه به هنگام حملهی ناپلئون به روسیه ایفا کرد. در جنگ میهنی 1812م. (1191ش.) * و نبرد بارادینو* نیز درخشید و سعی کرد لطف بزرگ امپراتور را جبران کند و لطف و وفاداری خود را نشان دهد. در سال 1816 م. (1195ش.) یرملُف به فرمانداری کل قفقاز گماشته شد. یرملف در موقعیتی این مسئولیت را برعهده گرفت که ضعف نظامی و سیاسی دولت قاجاریه شاه و نایب السلطنه را به وجود قبول مصالحه وا داشته بود و بنابراین فرصت بیشتری برای تحقق برنامه خود یعنی اضافه کردن مناطق قفقاز جنوبی به روسیه داشت. از نظر تزار الکساندراول، یرملف گزینهی مناسبی برای اداره متصرفات قفقازی پس از مصالحه با ایران و تثبیت قدرت روسیه در آن سرزمین ها بود. وی فعالیت های زیادی برای روسی سازی ایالات الحاقی به روسیه انجام داد. او شورایی از سردمداران و افراد سرشناس هر منطقه تشکیل داد و آنها را «بیگ» و « آقا» خواند و با استفاده از شناختی که آنها نسبت به منطقه و آداب و رسوم مردم داشتند توانست نظام اداری، سیاسی و اقتصادی جدیدی در منطقهی قفقاز ایجاد کند و فرهنگ و شرایط آنها را به روسیه که حال خود را یک کشور توسعه یافته اروپایی می دانست نزدیک کند. وی در سال 1827 م.(1205ش.) به روسیه فراخوانده شد، چرا که امپراتور نیکلای اول* در قفقاز از او حمایت نمیکرد. وی برای مدت طولانی پست و مقام های عالی را دریافت کرد و در طول جنگ کریمه نیز ژنرال 76 ساله موقعیت افتخاری فرماندهی شبه نظامیان را برعهده داشت. ژنرال یرملوف در تمام جنگهایی که در طول عمرش در روسیه اتفاق افتاد به عنوان فرماندهای شجاع و سختگیر وگاهی حتی بی رحم جنگید. الکسی پتروویچ یرملوف در 11 آوریل 1861 درگذشت و طبق وصیت خود درشهر آریول روسیه به خاک سپرده شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(106, 26, '26. Ива́н Гро́зный', NULL, '1530-1584', '909-963', 'ایوان مخوف', NULL, 'تزار روسی ایوان چهارم (ایوان واسیلویچ) در 25 اوت سال 1530م. متولد شد. وی در 3 سالگی پس از فوت پدر به سلطنت نشست و مادرش یلناگلینسکایا نایب السلطنه ی او شد. ایوان از 17 سالگی خود سلطنت را به دست گرفت اما مشارکت مستقیم و مستقل وی در امور از سال 1549 م. (927ش.) آغازشد. ایوان برای مقابله با اشراف و درباریانی که در کودکی بدترین رفتارها را با او داشتند و حفظ حکومت خود دست به مبارزهی جدی علیه آنها کرد و هرگونه مخالفت از سوی آنها مساوی با مصادره زمین ها، تبعید و یا اعدام بود. درسال های سلطنت ایوان چهارم خانهای کازان و استراخان متحد مسکو شدند و به افتخار این اتحاد وی دستور ساخت حرم واسیلی مقدس را در میدان سرخ شهر مسکو داد. در زمان زمامداری ایوان روابط تجاری مستقیم با انگلستان شکل گرفت. ایوان در بین مردمان زمان خود فردی با سواد و با ذوق ادبی فراوان بود که نقش مهمی در توسعه صنعت چاپ داشت. وی در میان مردم لقب مخوف –گروزنی- را گرفت اما شخصیت او در میان ترانه های فولکلور از سوی مردم عادی شخصیتی مثبت است چرا که\r\n\r\nجنگ و خشم ایوان بیشتر بر سر اشراف و درباریان بود و این باعث می شد مردم وی را حافظ جان و حق خویش بدانند. سوءظن فراوان وی نسبت به اطرافیان که گمان می کرد درصدد تسخیر جایگاه وی هستند تا جایی پیش رفت که پسرخود را به قتل رساند. ایوان در سال 1584 م. درگذشت و در شهر آرخانگِلسک به خاک سپرده شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(107, 27, 'Импера́тор', NULL, NULL, NULL, 'امپراتور (شاهنشاه)', NULL, 'این اصطلاح نخستین بار در روم باستان برای اطلاق به افراد دارای قدرت برترنظامی، قضایی، اداری استفاده میشد. در معنای معاصر برای اشاره به فردی که در راس حکومتهای فرد محور قرار دارد مورد استفاده قرار میگیرد. در برخی منابع فارسی وجه تمایز معنایی امپراتور در مقایسه با کلمات مترادف (تزار، پادشاه، شاه)، حکومت وی برچندین ایالت یا کشور ذکر شده است که از این نظر میتواند با کلمه ی شاهنشاه در زبان فارسی معادل در نظر گرفته شود.\r\n\r\nاز سال 1721 با اعلام روسیه به عنوان امپراتوری توسط پترکبیر، از کلمهی امپراتور درکنار تزار برای اشاره به فرد اول حکومت استفاده میشد.\r\n\r\nСр. ца́рь, мона́рх, коро́ль\r\n\r\n28.Императрица\r\n\r\nامپراتور زن ، شهبانو\r\n\r\nدرتاریخ روسیه تزاری چهار امپراتور زن حکومت کردند که عبارتند از: کاترین اول*، آنا ایوانُونا، الیزابت پترُونا، کاترین کبیر*.\r\n\r\n2) همسر شاه ، شهبانو', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(108, 28, '29.Исмаил Бейк', NULL, NULL, NULL, 'اسماعیل بیگ', NULL, 'اسماعیل بیگ اعتماد الدوله سفیر روسیه در دربار شاه تهماسب دوم بود. در زمان زمامداری شاه تهماسب دوم دولت صفوی شرایط نامساعدی داشت، حملهی محمود افغان به اصفهان از یک سو و دستور پترکبیر* برای حمله به قفقاز از سوی دیگر، باعث شد که شاه تهماسب احساس خطر کرده و اسماعیل بیگ را به عنوان سفیر خود به روسیه بفرستد. هدف تهماسب از درخواست این مذاکرات، ایجاد اتحاد بین دولت روسیه و ایران در برابر نیروهای شورشی افغان بود. این سفر نهایتا به امضای عهدنامهی سنت پترزبورگ بین دولت روسیه و اسماعیل بیگ بود انجامید که بدون توجه به دستورات شاه تهماسب تدوین و امضا شده بود. شاه تهماسب عهدنامه را به رسمیت نشناخت و نهایتا اسماعیل بیگ پس از بازگشت به ایران دستگیر و تبعید شد', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(109, 29, '30. Ки́ев', NULL, NULL, NULL, 'کییف', NULL, 'در زمان های قدیم مرکز اسلاو شرقی و پایتخت قدرتمند روس کیفی بود. صحبت در مورد کییف در آسیا و اروپا بر سر زبان ها بود. در آثار مکتوب تاریخی «داستان زمانهای کهن» ( по́весть временны́х лет ) و «کلامی در باب لشکرکشی ایگور» сло́во о полку́ И́гореве در مورد این شهر سخن به میان آمده است. بر اساس افسانه ها در پایان قرن پنجم میلادی 3 برادر به نام های کی، شِک و خاریف و خواهرشان لیبد در ساحل رود دنِپر شهری را بنا کردند و به احترام برادر بزرگترشان شهر را کییف نامیدند. قبایل اسلاو شرقی \"درولیان، پالیان، اولیچی، لیپوریان\" در اطراف کییف گرد هم آمدند. در سال 882م. (261ش.) فرمانروای نُوگاراد آلِگ، کییف را تسخیر کرد و آن را پایتخت روس باستان (مهد سه گروه نژاد اسلاو- روسها، اوکراینیها و بلاروسها) نامید. به مرور کییف مرکز بزرگ سیاسی قبایل اسلاو شرقی شد. این قبایل به زبان روسی باستان (اسلاو شرقی که بعدها سه زبان امروزی روسی، اوکراینی و بلاروسی از آن به وجود آمدند) سخن میگفتند. در سال 988 م. با مسیحی شدن روس باستان* (انتخاب مسیحیت به عنوان دین رسمی با تصمیم ولادیمیر مقدس*) روابط سیاسی، فرهنگی با امپراتوری بیزانس، بلغارستان و دیگر دولتهای اروپایی و خاورمیانه بهبود یافت. در قرن 11م. کییف یکی از مشهورترین مراکز تمدن در دنیای مسیحیت شد، شهر بیش از 150 هزار نفر جمعیت داشت و حدود 400 کلیسا درآن بنا شده بود. یکپارچگی دولت کییف پس از مرگ ولادیمیر ماناماخ* در سال 1125 م. از بین رفت و در این سرزمین چند خاننشین به وجود آمد که به تنهایی نمی توانستند در برابر تهاجم بیگانگان مقاومت کنند. خان باتی، از خانهای تاتار، از این موقعیت استفاده کرد . در سال 1240م. (619ش.) کییف نابود و خالی از سکنه شد. این مساله حدود 100 سال کییف را از پیشرفت باز داشت. به همین دلیل در مورد این شهر در انتهای سده 13 م. اطلاعات خیلی کمی برجای مانده است. این شهر در سال 1362 م. (740 ش.) به تصرف ارتش بزرگ لیتوانی در آمد. در انتهای قرن 16 میلادی – قیام مردم اوکراین علیه اشغالگران آغاز شد. در سال 1648م. ارتش کییف به رهبری باگدان خمِلنیتسکی وارد عمل شد و به زودی بخش بزرگی از اوکراین و کییف آزاد شد. باگدان مجبور بود که همزمان در چند جبهه بجنگد. با لیتوانی و لهستان، با خان کریمه و سلطان ترکیه. او برای کمک نظامی پیش شاه مسکو رفت و در سال 1654 م. (1033ش.) در شهر پریاسلاو اتحاد مسکو و اوکراین امضا شد و کییف تبدیل به بخشی از امپراتوری روسیه شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(110, 30, 'Кня́зь', NULL, NULL, NULL, 'حاکم، رئیس قبیله، شاهزاده', NULL, 'این عنوان در متون فارسی معمولا با اصطلاح شاهزاده معادل قرار داده شده است، اما مطالعه متون روسی نشان دهنده ی چندمعنایی بودن آن برای اطلاق به مفاهیم زیر است:\r\n\r\nرئیس قبیله\r\n\r\nمقامی که عنصر ضروری و جدایی ناپذیر سیستم اجتماعی روسیه باستان بود. این عنوان بارها در نوشته های تاریخی روسیه باستان برای اشاره به رهبران قبایل مختلف مانند درولیان و ویاتیچ به چشم میخورد.\r\n\r\nاولین افرادی که به عنوان رهبر قبیله از آنها یاد می شود ( مانند رهبران قبیله کییف به ویژه آلِگ ، ایگور ، سویتاسلاو) رهبری محدودهی مکانی خاصی را بر عهده نداشتند. آنها فاتحان دورهگردی بودندکه بیشتر به دنبال یافتن سرزمین های جدید برای غارت و دستیابی به اموال بودند تا گسترش قلمرو خود.\r\n\r\nحاکم\r\n\r\nولادیمیر مقدس اولین حاکمی است که در یک محدوده ی مکانی مشخص (کییف) مستقر میشود. همزمان با او یاروسلاو را میتوان نخستین حاکم با ویژگی تمایل به حفظ یک ناحیه مشخص دانست. مناطق جداگانه ای که بخشی ازقلمرو حکومتی ولادیمیر و یاروسلاو بودند ، ارتباط کمی با یکدیگر داشتند و حاکمان پسران خود را به عنوان نائب حاکم به سرزمین های تحت حکومت خود میفرستادند. با مرگ یاروسلاو، وحدت ظاهری سرزمین روسیه از بین می رود و پسران وی فرمانروایان مستقل مناطق خود می شوند. در این بین حاکم کییف که لقب حاکم اعظم را به خود اختصاص داده بود، در میان سایر حاکمان از جایگاه والاتری برخوردار بود. نقشهای اصلی حاکمان در روسیه باستان عبارتند از: قانون گذاری، فرماندهی جنگ و دفاع از سرزمین خود (که مهمترین مسئولیت وی به شمار میرفت). برای دفاع از سرزمین های تحت حکومت، حاکمان در کنار خود یک فرمانده نظامی که کاملا تحت فرمان وی بود و یک نماینده مردمی که وظیفه اجرای فرامین مجلس وچه (شورای مردمی در روسیه باستان) را برعهده داشت، در نظر میگرفتند. علاوه بر این حاکمان وظایف انجام امور قضایی را نیز به طور مستقیم یا از طریق نیابتی برعهده داشتند. حاکمان در ازای انجام وظایف خود بخشی از خراج ، درآمد دادگاه ها و دادوستد های تجاری را دریافت میکردند. مالکیت خصوصی بخشی از سرزمین و دریافت بخشی از غنایم جنگی نیز از دیگر امتیازات آنها به شمار میرفت. در عین حال تامین مالی مشاوران و نیروهای نظامی از وظایف آنها بود. حاکمان در همه مناطق قدرت یکسانی نداشتند. در گالیچ قدرت حاکمان به شدت توسط طبقات بالایی و در پولوتسک، اسمولنسک ،نُوگاراد و پسکوف توسط مجلس وچه محدود میشد، که گاها حتی به برکناری آنها نیز ختم میشد. یوغ تاتار *، در میان دلایل دیگر ، به افزایش قدرت و\r\n\r\nبرجسته شدن جایگاه حاکم مسکو در میان دیگر حاکمان کمک کرد. رفته رفته همهی حاکمان به حاکم مسکو پیوستند، جایگاه خود را از دست دادند و به درجه ی بایارها تنزل یافتند.\r\n\r\nشاهزاده\r\n\r\nعنوانی که به وارثان حاکمان و یا به افرادی که در دوره ی حکومت تزاری شایسته دریافت این عنوان شناخته می شدند، اطلاق می گردید.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(111, 31, '32.Короле́ва', NULL, NULL, NULL, 'ملکه', NULL, '', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(112, 32, '33.Коро́ль', NULL, NULL, NULL, 'شاه', NULL, 'یکی از عناوینی که به سردمدار حکومتهای فرد محور اطلاق میشود. این اصطلاح معمولا برای اشاره به رهبر یک حکومت سلطنتی مورد استفاده قرار میگیرد.\r\n\r\nСр. император, монарх, царь', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(113, 33, '34.Креще́ние Ру́си', NULL, '988', '388', 'مسیحی شدن روس باستان', NULL, 'واقعهی انتخاب مسیحیت به عنوان دین رسمی روسیه. هنگامیکه شاهزاده ولادیمیر مقدس به سلطنت رسید دستور داد که معبدی از مهمترین خدایان بت پرستی را درکییف بسازند. اما پس از مدتی احساس کرد که کشور نیاز به یک خدای واحد دارد که قبایل مختلف را تبدیل به یک ملت متحد کند.کشورهای اطراف روسیه خدایان متفاوتی را میپرستیدند. مسلمانان الله را، یهودیان یهوه و مسیحیان خدای مسیحی را. با اینکه هرکدام خداوند یکتا را میپرستیدند اما هر یک قوانین و آداب خاص خود را داشتند، به همین دلیل انتخاب آسان نبود. شاهزاده ولادیمیر در سال 986م. (388ش.) سفیرانی را از بلغارستان، رم، ایران و یونان دعوت کرد که نمایندگان ادیان اسلام، مسیحیت-غربی، یهودیت و مسیحیت-شرقی بودند. یک سال پس از آن نمایندگان خود را برای بررسی ادیان به کشورهای مختلف فرستاد و از میان آنها شیفتهی روایت نمایندگان بیزانس از مسیحیت شرقی شد و مسیحیت ارتدکس را بهعنوان دین رسمی سرزمینهای تحت حاکمیت خود انتخاب کرد. بدین ترتیب روسها پرستش خدایان طبیعی را کنارگذاشته و به مسیحیت گرویدند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(114, 34, '35.Кулаки́ (крестья́нин)', NULL, NULL, NULL, 'کولاکها', NULL, 'کشاورزان به نسبت مرفهی که در دوران حکومت استولپین نخست وزیر معروف زمان سلطنت تزار نیکالای دوم* صاحب زمین شده بودند و طبقه جدیدی را در میان دهقانان روسی تشکیل میدادند. در سال 1917 م. (1296ش.)که رژیم تزاری سرنگون شد پانزده درصد کشاورزان روسیه کولاک بودند و بقیه صاحب زمین های زراعی و یا کارگر کشاورزی بودند ولی نیمی از محصولات زراعی روسیه بهوسیلهی کولاکها تامین میشد. بعد از پیروزی انقلاب بلشویکی* و در نخستین سالهای حکومت لنین* کولاکها تحت فشار قرار گرفتند و محصولات اضافی آنها ضبط و مصادره شد. به همین جهت کولاکها از فعالیت خود کاستند و مقاومت آنها در برابر بلشویکها باعث بروز قحطی شد و درنتیجه تغییر سیاست لنین و اعلام سیاست نوین اقتصادی گردید. سیاست جدید اقتصادی که وصول مالیات یا خرید محصولات کشاورزی از کولاکها را جانشین ضبط و مصادرهی محصولات اضافی آنها نموده بودند موجب تجدید حیات کولاکها و افزایش تولیدات کشاورزی روسیه شد، به طوریکه در سال 1927م. (1306ش.) یعنی در آخرین سال اجرای سیاست نوین اقتصادی تولید محصول غله در شوروی به حداکثر خود رسید، ولی با زمزمهی اشتراکی کردن کشاورزی و ضبط اراضی، حتی قبل از اجرای نخستین برنامهی پنج ساله اقتصادی این تولیدات به سرعت کاهش یافتند. به واسطهی این تغییرات کولاکها محصولات اضافی خود را احتکار کردند و از فروش آنها به دولت خودداری نمودند. مقاومت کولاکها موجب خشم استالین و شدت عمل در اجرای طرح اشتراکی کردن کشاورزی شد و این طرح که قرار بود در طول برنامهی پنج ساله و به تدریج عملی شود به زور و اجبار در دوسال اجرا شد. استالین تصمیم گرفت کولاکها را به عنوان یک طبقه از میان بردارد و مقاومت آنها در برابر ماموران دولت موجب کشتار بیرحمانه میلیونها نفر و یا تبعید آنها به سیبری شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(115, 35, '36. Кулико́вская би́тва', NULL, '1380', '759', 'نبردکولیکُف', NULL, 'در تاریخ 8 سپتامبر سال 1380 م. (18 شهریور 759 ش.) نبردی میان ارتش اردوی زرین تحت فرماندهی مامای و روسای قبایل روسیه تحت فرماندهی شاهزاده دمیتری دونسکی درگرفت. این نبرد در نزدیکی رودخانه دُن شکل گرفت و در نتیجه آن استقلال مسکو بازگشت و دولت روسیه مدرن شکل گرفت، اما باعث افول قدرت و عدم تسلط کامل مغولان نشد.\r\n\r\nКуту́зов, Михаи́л Илларио́нович Голени́щев-\r\n\r\n[1745-1813]/ [1192- 1124] میخاییل ایلاریوناویچ گالِنیشِف کوتوزف\r\n\r\nمیخاییل ایلاریوناویچ کوتوزف فرمانده کل ارتش روسیه در طول جنگ میهنی* 1812 است. او در طول زندگیاش پیروزیهای بسیاری کسب کرده است که مشهورترین آنها نبرد بارادینو* بوده است. کوتوزف در سال 1745م. (1124ش.) در سنت پترزبورگ متولد شد. او تحصیلات ابتدایی خود را در خانه گذراند و در سال 1759م. (1137ش.) وارد مدرسه نظامی توپخانه – مهندسی دربار شد. وی در سال 1769م. (1147ش.) فارغ التحصیل شد و به زودی سمت فرماندهی پیاده نظام را دریافت کرد. در سال 1770م. (1148ش.) وی را به ارتش رومیانتسف منتقل کردند. کوتوزوف همراه این ارتش در جنگ با ترکیه شرکت کرد و در سال 1771 م. (1149ش.) به سبب کسب موفقیتهای فراوان به درجه سرهنگی ارتقا یافت. وی در سال 1772م. (1150ش.) به ارتش دوم دالگاروکی درکریمه منتقل شد و در یکی از نبردهایش مجروح شد و برای درمان به اتریش فرستاده شد. کوتوزف پس از بازگشت به روسیه در سال 1776م. دوباره وارد خدمت نظام شد و به زودی درجه سرلشکری را دریافت کرد. سرلشکر کوتوزف در سال 1774 م. (1152ش.) در یکی از نبردهایش از ناحیهی چشم چپ مجروح شد اما برخلاف تصور عموم بینایی خود را از دست نداد. او در جنگ روسیه و لهستان شرکت کرد. وی پس از مرگ کاترین کبیر* نیز در دربار پاول اول* باقی ماند و درسالهای 1798 تا 1802 م. (1180-1176ش.) به عنوان فرمانده در لیتوانی، سنت پترزبورگ*، ویبورگ و فنلاند خدمت کرد. در طول جنگ میهنی 1812م. الکساندر اول کوتوزوف را به عنوان فرمانده کل نیروهای ارتش روسیه منصوب کرد. استراتژی عالی وی در طول نبردهای بارادینو* و تاروتینسکی موجب شکست ارتش ناپلئون شد.کوتوزف\r\n\r\nدر 16 آوریل 1813 (1192ش.) درگذشت و درکلیسای جامع کازان واقع در شهر سنت پترزبورگ به خاک سپرده شد.\r\n\r\n(Ле́нин) Улья́нов, Влади́мир Ильи́ч', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(116, 36, '', NULL, '1870-1924', '1302-1249', 'ولادیمیر ایلیچ اولیانُف (لنین)', NULL, 'ولادیمیر ایلیچ اولیانف (لنین) پایهگذار حزب کمونیست و دولت شوروی است. او در 10 آپریل 1870 (21 فروردین 1249) در سیمبیرسک متولد شد. خانوادهی او از قشر متوسط بودند، پدرش بازرس مدرسه و مادرش دختر پزشک بود. با توجه به حساسیت مادر فرزندان مسلط به زبان های خارجی بودند (لنین تسلط کامل به زبان آلمانی داشت، فرانسه را میخواند و صحبت میکرد، به نسبت انگلیسی را کمتر میدانست). او در سال 1887م. (1256ش.) با رتبه عالی از دبیرستان فارغ التحصیل شد. در همان سال خانواده لنین به سامارا نقل مکان کردند؛ جاییکه وی برای اولین بار با آثار مارکسیستی آشنا شد. لنین در سال 1891م. (1270ش.) وارد دانشکدهی حقوق دانشگاه کازان شد. در همان سال پنج دانشجو به دلیل توطئه در قتل تزار الکساندر سوم به دار آویخته شدند، که یکی از آنها برادر لنین، الکساندر ایلیچ اولیانوف، بود. لنین از اعدام برادرش توسط تزار سرتاپا خشم و انزجار شد. بعد از مرگ الکساندر، ولادیمیر هفده ساله با ضجه گفت:«کاری میکنم تاوان این کارشان را بپردازند! قسم میخورم!». لنین در دانشگاه به دنبال فعالیتهای سیاسی و انجمن دانشجویی غیرقانونی بود و تنها 3 ماه پس از ورودش به دانشگاه به دلیل شرکت در اغتشاشات دانشجویی از دانشگاه اخراج شد. وی پس از چند سال در آزمون\r\n\r\nورودی دانشگاه سنت پترزبورگ شرکت کرد و در رشتهی حقوق مشغول ادامه تحصیل شد. لنین در سال 1895 م. (1274ش.) به خارج از کشور رفت و محافل پراکنده مارکسیستی را در \"اتحادیه مبارزه برای آزادی طبقه کارگر\" متحد کرد. هدف اصلی او سرنگونی استبداد بود. وی در همان سال دستگیر شد و بیش از یک سال را در زندان گذراند، سپس به مدت سه سال به سیبری، به روستای شوشنسکویه تبعید شد. لنین در آنجا با کروپسکایا که یکی از تبعیدیهای پترزبورگ بود ازدواج کرد، که تا آخر عمر دستیار و همفکر لنین باقیماند. در تبعید لنین این فرصت را یافت که با سایر تبعیدیان ارتباط برقرارکند و در غنیترین کتابخانه کراسنویارسک کار کند؛ جاییکه توانست بیش از 30 مقاله بنویسد. لنین پس از تبعید همچنان به فعالیتهای انقلابی خود در داخل و در خارج از روسیه ادامه داد. در پایان اکتبر 1917م. (1296ش.) ، لنین به طور غیرقانونی از ویبورگ به پتروگراد رسید، دستور حمله به کاخ زمستانی را داد و انقلاب اکتبر شکل گرفت و پس از آن برای نخستین بار به عنوان رهبر رسمی حزب سوسیال دموکرات کارگری روسیه (بلشویک*) سخنرانی کرد. با وجود از بین رفتن دولت موقت در انقلاب اکتبر و پیروزی بلشویکها، تا سال 1922م. (1301ش.) جنگ داخلی بین طرفداران انقلاب (\"سرخها-بلشویکها*\") و مخالفان آن (\"سفیدها- منشویکها*\") ادامه داشت. جنگ به یک فاجعه ملی تبدیل شد، جان میلیون ها نفر را گرفت و کشور را در هرج و مرج و فقر فرو برد. در طول جنگ داخلی در روسیه ، لنین شخصا آغازگر و یکی از سازمان دهندگان اصلی سیاست \"سرکوب سرخ\" بود. بر اساس این سیاست لنین دستور اعدام دسته جمعی تمامی مخالفان آرمان های انقلاب و تبعید افراد غیرقابل اعتماد به اردوگاه های کار اجباری را صادر میکرد. در ژوئیهی سال 1918 (1297ش.) دستور تیرباران تزار نیکلای دوم* و خانواده اش را صادر کرد. در ماه می 1922 (1301ش.)، لنین به شدت بیمار شد. وی کمی پیش از مرگش نگران مسئله جانشینی خود شده بود. گرچه او هرگز جانشینی برای خود تعیین نکرد، آشکارا به حزب هشدار داد که نمی خواهد استالین* جانشین او شود. لنین در نامه ای به حزب که حکم آخرین وصیت او را داشت، با هشدار در مورد شیوههای کار استالین خواستار برکناری این مرد گرجستانی از سمت دبیرکلی حزب شده بود. اکثر اعضای حزب هرگز از وصیت لنین آگاه نشدند و هنگامی که این نامه در گردهمایی خصوصی کمیته مرکزی قرائت شد، لِف کامنف و گریگوری زینویف که از به حکومت رسیدن تروتسکی نظامی قدرتمند در هراس بودند، با چشم بستن بر روی جاه طلبی ها و قدرت استالین*، هشدار لنین را نادیده گرفتند و به حمایت از استالین* پرداختند. لنین پس از دومین سکته اش به منطقه گورکی نقل مکان کرد و تا آخرین سالهای زندگی خود را در آنجا گذراند. در ژانویه 1924 (1302ش.)، وضعیت سلامتی لنین ناگهان به شدت وخیم شد و وی در 21 ژانویه 1924 (1302ش.) پس از سومین سکته اش درگذشت. مقبرهی او به همراه جسد مومیایی شده اش در میدان سرخ قرار دارد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(117, 37, 'Манголо-тата́рское и́го', NULL, '1206', NULL, '', NULL, 'یوغ مغول- تاتار [585]\r\n\r\nاین اصطلاح برای اشاره به حکمرانی مغولها به روسیه استفاده می شود. مغولان به سرکردگی چنگیزخان در سال 1206م. (585ش.) حرکت خود را از سرزمین مادری خود در آسیای مرکزی به بیرون در همه جهت آغاز کردند. یکی از نخستین شهرهای روسیه که به دست مغولان افتاد ریازان در 800 کیلومتری شمال شرقی کییف بود. در طول سالهای حمله و تسلط مغول شاهزاده مسکو(ایوان سوم) با قبول ظاهری هرآنچه مغولان می گفتند زمام امور را در دست گرفت و با زیرکی برقدرت خود افزود و در سدهی پانزدهم، ضعف مغول و قدرت و اتحاد شاهزادگان باعث ظهور امپراتوری جدید روسیه شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(118, 38, '40.Меньшевики́', NULL, NULL, NULL, 'منشویک ها', NULL, 'منشویکها مانند بلشویکها* اعضای یکی از دو شاخه اصلی حزب سوسیال دموکرات و جنبش انقلابی روسیه بودند. این دو شاخه در سال ۱۹۰۳م. (1281ش.) به دنبال اختلاف نظر میان ولادیمیر لنین * و یوری مارتُف که هر دو عضو حزب سوسیال دموکرات کارگری روسیه بودند، بوجود آمدند. این اختلاف نظرها بر اساس برداشتها و قرائتهای متفاوت از مارکسیسم در دومین کنگره حزب در لندن پدید آمد. پس از انقلاب فوریه ۱۹۱۷ م. منشویکها بیشتر مناصب حکومتی روسیه را در اختیار گرفتند؛ اما این مناصب در جریان انقلاب اکتبر ۱۹۱۷م. به دست بلشویکها افتاد. سپس منشویکها کوشیدند به صورت یک اپوزیسیون قانونی درآیند، اما بلشویکها* در سال ۱۹۲۲م. (1300ش.) آنها را سرکوب کردند. در سال ۱۹۳۱م. استالین* یک سلسله محاکمههای نمایشی را علیه رهبران منشویکها انجام داد و به شدت آنها را سرکوب کرد و از صحنه سیاسی شوروی حذف کرد. از رهبران معروف و تاثیرگذار حزب میتوان به یوری آسیپُویچ مارتُف، پاول واسیلویچ آکسلورد، گریگوری والنتینویچ پلخانُف، آلکساندر نیکلایویچ پاترسُف اشاره کرد. میانه روی منشویک ها به گونهای بود که در جریان اوج انقلاب به بلشویکها نزدیک بودند و در دوران افول آن - به لیبرالها. آنها برخلاف بلشویکها که پیرو مارکسیسم رادیکال بودند، از ایده مانیفست کمونیست پیروی میکردند. آنها معتقد بودند که برای تغییرات باید دموکراتیک عمل کرد و باید به جامعه فرصت تغییر را داد اما لنین و بلشویکها عقیده داشتند که برای تغییرات باید انقلاب کرد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(119, 39, 'Мона́рхپادشاه', NULL, NULL, NULL, '', NULL, 'عنوان کلی برای اشاره به سردمدار حکومت های فرد محور و رهبر یگانه ی دولت، که با نظر خود و به تنهایی قدرت را اداره میکند نه از طریق تفویض اختیار. به جز در موارد نادر، قدرت پادشاه مادام العمر است و تاج و تخت به جانشین وی که معمولا فرزند یا یکی از افراد خاندان او است، منتقل می شود. در برخی از کشورها پادشاه یک عنوان صوری است که مسئولیت حکومتی خاصی برعهده ندارد. این سمت در کشورهای مختلف با عناوین گوناگونی مانند شاه، سلطان، امیر و یا دوک اعظم شناخته میشود.\r\n\r\nСр. импера́тор, коро́ль, царь', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(120, 40, 'Владимир Все́володович Мономах', NULL, '1125-1053', NULL, '', NULL, 'ولادیمیر فوالاداویچ ماناماخ] 503-431[\r\n\r\nولادیمیر ماناماخ یکی از فرمانروایان سلسلهی روریکویچ در روس باستان است. ماناماخ نوهی ولادیمیر مقدس است. مادر ولادیمیر ماناماخ، آنا شاهدخت بیزانسی، دختر پادشاه بیزانس بود. ولادیمیر را به نام پدر بزرگش- امپراتور بیزانس ماناماخ نامیدند. زمانیکه برادرانش بر سرجانشینی بحث داشتند، ولادیمیر حاکمان را جمع کرد و سعی کرد که آنها را آشتی دهد. او تلاش میکرد که اتحاد را در روس باستان (روس کییفی) حفظ نماید و به درخواست اهالی کییف، فرمانروای این شهر شد. وی شهرهای بسیار زیادی را در اطراف رود دنپر ساخت. در زمان فرمانروایی او بود که شروع به نوشتن تاریخ روسیه کردند. یکی از آثار به جای مانده از آن زمان که در حال حاضر در موزهی کرملین مسکو نگهداری میشود، تاج برلیان و زنجیر طلایی است که به عنوان سمبلهای قدرت پادشاهی از بیزانس برای ولادیمیر فرستادند. ولادیمیر با گیتا شاهدخت انگلیسی ازدواج کرد. او 8 پسر و 4 دختر داشت . یکی از دلایل اصلی مشهور بودن وی در تاریخ روسیه دانایی و حکمت وی بود، و با\r\n\r\nنوشتن کتاب هایی مانند \"چگونه باید زیست و چگونه حکومت کرد\" ، \"اصول تربیت فرزندان\" و ... سعی داشت آن را به نسلهای بعد از خود منتقل کند. (بگیم ماناماخ یعنی چی)', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(121, 41, 'Москва́', NULL, NULL, NULL, 'مسکو', NULL, 'مسکو یکی از باستانی ترین شهرهای روسیه است. نام مسکو برای نخستین بار در نوشته های سال 1147م. (525ش.) به چشم می خورد. تاریخ دانان \"یوری دالگاروکی\" را پایه گذار مسکو می دانند. وی درسال 1156 م. (534ش.) با ساخت یک قلعه چوبی شهر را بنا کرد. وجود باتلاقها و جنگلهای غیرقابل نفوذ واقع در سواحل رودخانه مسکو، قرارگیری در مسیر تجاری و بازرگانی دلایل اصلی برای انتخاب این منطقه به شمار میروند. از میانهی سدهی دوازدهم تا شروع قرن سیزدهم دورهی بسیار تاثیرگذاری برای پیشرفت مسکو و تبدیل آن به یک شهر قرون وسطایی بود. مسکو بزرگترین مرکز فرهنگی روسیه شد؛ جاییکه علم، معماری و هنر در آن توسعه یافت. در عرض دو قرن مسکو از یک خاننشین تبدیل به پایتخت دولت متحد روسیه شد. در سال 1721م. (1099ش.) با وجوداینکه پایتخت از مسکو به سنت پترزبورگ* منتقل شد اما کماکان این شهر موقعیت خود را به عنوان پایتخت دوم حفظ کرده بود و حتی تاجگذاری تزارها* در این شهر انجام میشد. از 12 مارس 1918 (1296ش.) مسکو* دوباره به پایتخت روسیه تبدیل شد و از 3 دسامبر 1922 (1301ش.) تا 25 دسامبر 1991 (1370ش.) پایتخت اتحاد جماهیر شوروی* بود. از واقعهی آتش سوزی مسکو در زمان جنگ میهنی* به عنوان یکی از حماسی ترین وقایع تاریخی روسیه یاد میشود.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(122, 42, 'Не́вская би́тва', NULL, '1240', '619', 'نبرد نوا', NULL, 'نبرد الکساندر یاروسلاویچ پادشاه نُوگاراد* در برابر نیروهای سوئدی در تاریخ 15 جولای سال 1240 (25 تیر 619)که با پیروزی روسها همراه شد. همین مسئله باعث شد که نام او به عنوان الکساندر نِفسکی* در تاریخ روسیه ثبت شود. این نبرد از این روی اهمیت داد که باعث حفظ سواحل خلیج فنلاند شده و اجازه قطع تجارت بین روسیه و غرب را نداد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(123, 43, '45. Не́вский, Алекса́ндр Я́рославич', NULL, '1220-1263', NULL, '', NULL, 'الکساندر یاراسلاویچ نِفسکی ]642-598[\r\n\r\nالکساندر یاراسلاویچ نفسکی حاکم و فرماندهی روسی از خاندان روریکویچ بود. در زمان حکومت او بود که روس باستان* توانست از استقلال خود در برابر غرب کاتولیک دفاع کند. معروف ترین نبرد وی در برابر سوئدی ها نبرد نوا* بود که پس از آن لقب نفسکی را دریافت کرد. وی در سال 1247م. (625ش.) پس از مرگ پدرش کنترل کییف* که توسط تاتارها نابود شده بود را به دست گرفت. وی به مدت 6 سال در برابر حملات دشمن دفاع کرد و سپس نووگاراد را به مقصد ولادیمیر ترک و در آنجا حکومت کرد. الکساندر یاروسلاویچ نفسکی در تاریخ روسیه نقش اساسی داشته است. او در طول زندگی خود در هیچ نبردی شکست نخورد و همیشه مورد علاقه و حمایت کلیسای جامع ارتدکس بود. او را میتوان یک فرمانده و دیپمات با استعداد توصیف کرد که روس باستان را در برابر بسیاری از دشمنان حفظ کرد و از لشگرکشی تاتارهای مغول جلوگیری کرد. او در 14 نوامبر 1263م. (642ش.) در گارادتس درگذشت و درشهر ولادیمیر به خاک سپرده شد. در سال 1724 (1102ش.) به دستور پترکبیر بقایای جسد وی به صومعه الکساندر نفسکی در سنت پترزبورگ *منتقل شد. امروزه خیابانها و میادین زیادی به یاد او نامگذاری شده است.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(124, 44, '46.Николай II', NULL, '1868-1918', '1296-1246', 'نیکلای دوم', NULL, 'آخرین تزار* خاندان رومانُف* که نظام سلطنتی در روسیه با او پایان یافت. وی در 14 می 1896 (1247ش.) به پادشاهی رسید. جشن تاجگذاری او در 18 می با فاجعه ای عظیم در مسکوهمزمان بود. در جریان جشن تاجگذاری و به هنگام تقسیم هدایای امپراتور، به دلیل هماهنگی نادرست مراسم و همهمهی جمعیت باعث شد که هزاران نفر جان باختند و دهها هزار نفر زخمی شدند. این اولین رویداد خونین در تاریخ سلطنت نیکلای دوم بود. در زمان سلطنت وی روسیه با وقایع ناگوار زیادی روبرو شد: شکست در جنگ با ژاپن* درسال های 1904-1905م.، یکشنبه خونین 9 ژانویه 1905 (1284ش.)، جنگ جهانی اول و .... در 14 نوامبر 1894، نیکلای با الکساندرا فئوداراونا نوه ملکه ویکتوریا انگلستان ازدواج کرد. نتیجهی این ازدواج چهار دختر و یک پسر بود. ولیعهد وی الکسِی نیکلایِویچ مبتلا به بیماری هموفیلی بود، بیماری ایکه بطور وراثتی در دربار انگلستان وجود داشت و او از مادر به ارث برده بود. بیماری وی باعث ورود گریگوری راسپوتین* به دربار تزار* شد. در سال 1913 م. (1292ش.) روسیه به طور رسمی سیصدمین سالگرد سلطنت سلسله رمانُف را جشن گرفت، اما بدیهی بود که کشور از خودکامگی خسته است و عمر این سلطنت رو به اتمام است. در اوت 1914م. (1293ش.) روسیه در اتحاد با انگلیس و فرانسه با آلمان و اتریش-مجارستان مخالفت کرد و وارد جنگ جهانی اول شد. تزار نیکلای دوم با وضعیتی روبرو شد که هیچ تزار* دیگری روبرو نشده بود: تزارها در طول جنگهای ناخوشایند فرمان رانده بودند، اما نه جنگی به خونباری جنگ جهانی اول*؛ تزارها نا محبوب بودند، اما هیچگاه کل نظام تزاری با چنین وسعتی با مخالفت مردم روبرو نشده بود؛ تزارها درجریان قحطیها به حکومت خود ادامه داده بودند، اما هیچگاه فاقد یک ارتش نیرومند برای برقراری نظم\r\n\r\nنبودند؛ تزارها شورشهای دهقانی را درهم شکسته بودند، اما هیچگاه یک تزار با اعتراضات گسترده کارگران صنعتی روبه رو نشده بود. در نتیجهی این وقایع مجلس دوما دریافت که نیکلای دوم دیگر نمیتواند برکشور حکومت کند. بدین ترتیب یک دولت موقت* تشکیل شد که تا زمان برگزاری انتخابات حکومت کند. هیئتی از نمایندگان با تزار ملاقات کرد. او که انتخاب دیگری نداشت، کنارهگیری کرد و عصر 450 ساله حکومت تزاری روسیه به سر آمد. پس از کنارهگیری نیکلای دوم، برخی از روسها اصرار داشتند که برادر او میخاییل به عنوان تزار جای او را بگیرد، اما میخاییل دریافت که بدون حمایت عمومی او فاقد هرگونه قدرت واقعی خواهد بود. دربارهی روزهای پایانی زندگی آخرین تزار روسیه و همین دلیل حاضر به قبول مسئولیت نشد. در نتیجه این تحولات و سپس انقلاب اکتبر*، تزار و خانوادهاش ابتدا به شهر تابولسک تبعید شده و پس از آن در شهر یکاترینبورگ زندانی بوده و در همان شهر توسط ارتش سرخ خانوادهی تیرباران شدند. در مورد نحوهی مرگ وی و خانواده اش (به ویژه کوچکترین دختر وی آناستازیا) روایات گوناگونی در منابع مختلف وجود دارد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(125, 45, '47.Обро́к', NULL, NULL, NULL, 'آبرُک', NULL, 'آبرُک سهم ارابی که به صورت نقدی یا جنسی پرداخت میشد.در دورهی کاترین میزان آبرُک به شدت افزایش یافت. در دههی 1760 م. آبرُک معمولا بین یک تا دو روبل برای هر مرد بود. این مبلغ به طور مداوم افزایش یافت و در دهه 1770م. به دو تا سه روبل، در دههی 1780م. به چهار و در دههی 1790م. به پنج روبل رسید.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(126, 46, '48.Октябрьская револю́ция', NULL, '1917', '1296', 'انقلاب اکتبر', NULL, 'در اکتبر 1917م. (1296ش.) نارضایتی از دولت، جنگ و گرسنگی مردم را به خیابانهای سنت پترزبورگ کشاند.کارگران وسربازان شورایی تشکیل دادند که به دنبال قدرت سیاسی بود. ارتش به اعتصابکنندگان پیوست. تزار نیکلای دوم* از سلطنت کنارهگیری کرد.کشور به دست دولت موقت* افتاد و خانواده سطنتی دستگیر شده و به شهر توبولسک فرستاده شدند. علاوه بر دولت موقت، کمیته انقلابی نظامی پتروگراد نیز وجود داشت که توسط بلشویک ها* به رهبری لنین* و تروتسکی* هدایت میشد و گروههای مسلح گارد سرخ را سازمان میداد. در 25 اکتبر (7 نوامبر طبق تقویم جدید) 1917 (16 آبان 1296) ، با تصمیم کمیته پتروگراد ، گارد سرخ در پتروگراد به دنبال وقوع جنگ داخلی* پل ها ، ایستگاههای قطار، اداره پست، تلگراف را ضبط و به کاخ زمستانی، محل اقامت دولت موقت*، حمله کرد. به واسطهی این حمله اعضای دولت دستگیر شدند و بلشویکها* ایجاد دولت جدید - شوراهای نمایندگان کارگران ، دهقانان و سربازان - را اعلام کردند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(127, 47, 'Оте́чественная война́1812', NULL, NULL, NULL, 'جنگ میهنی(1191) 1812', NULL, 'به جنگ آزادی بخش روسیه در برابر تجاوزهای ناپلئون اطلاق می شود. رویدادهای مهمی که در راستای این جنگ در سال 1812 اتفاق افتاد عبارتند از:\r\n\r\nژوئن انتقال ارتش فرانسه از طریق نمان: نیروهای فرانسه در این جنگ نزدیک به 610 هزار نفر و نیروهای روسی حدود 240 هزار نفر بودند.\r\n\r\n6-4 آگوست: نبرد اسمالنسک، تلاش ناموفق ناپلئون برای شکست دادن نیروهای اصلی روسی\r\n\r\n8 آگوست: انتصاب میخاییل کوتوزف* به عنوان فرمانده میدان\r\n\r\n26 آگوست: نبرد بارادینو*\r\n\r\n1 سپتامبر: تشکیل شورای نظامی در روستای فیلی در غرب مسکو\r\n\r\nتصمیم کوتوزف برای ترک مسکو\r\n\r\nورود نیروهای فرانسوی به مسکو\r\n\r\n6-2 سپتامبر: آتش سوزی مسکو\r\n\r\nسپتامبر- اکتبر: کوتوزف مانور راهپیمایی تاروتینسکی را انجام می دهد و فرانسوی ها را مجبور به ترک مسکو و عقب نشینی در جاده قدیمی اسمالنسک می کند.\r\n\r\nهمزمان یک جنگ چریکی در حال وقوع است.\r\n\r\n14-16 نوامبر: نبرد برزینا\r\n\r\nنوامبر- دسامبر: شکست ارتش فرانسه\r\n\r\n14 دسامبر: خروج باقیماندهی ارتش بزرگ فرانسه از روسیه\r\n\r\nساختار این مدخل کلا فرق داره با مدخل های دیگه\r\n\r\nبهتره همین اطلاعات رو به صورت جمله های یکپارچه متن بیارید', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(128, 48, '50.Отмена крепостного права', NULL, '1861', '1239', '', NULL, 'انحلال نظام ارباب رعیتی\r\n\r\nنظام سرف داری یا برده داری یا همان نظام ارباب رعیتی از دیرباز در کشورهای اروپایی و روسیه رایج بود. در این شرایط روستاییان بر روی زمین های ملاکان و دولت کار می کردند و اگر مالکی قصد فروش زمینش را داشت، آنها با زمین فروخته می شدند. الکساندر دوم در زمان پادشاهی پدرش به همراه یک گروه به بازدید از سرزمینهای سیبری رفتند و از شرایط بد زندگی مردم آگاه شد. او پس از تزارشدن دستور اجرای برنامهی اصلاحات را صادر کرد و دستور آزادی سرفها و روستاییان را صادر کرد. اما برنامهریزی برای این اصلاح کار آسانی نبود، دولت نمیتوانست تمام آن زمینهایی که مردم بر روی آن کار میکردند و به آنها حس مالکیت داشتند را در اختیار آنها قرار دهد چرا که مورد مخالفت شدید ملاکان قرار میگرفت. در نهایت در سال 1861م.(1239ش.) برنامه اصلاحات اعلام شد. اصلاحات الکساندر دوم موجب آزاد سازی 22536000 نفر شد و به همین دلیل به وی لقب آزادکننده داده شد. اما آزادی کامل سرف ها بلافاصله صورت نگرفت و برای آن دورهی زمانی دو ساله تعیین شد. در این دوره آنها ملزم به انجام وظایف پیشین خود بودند و به همین دلیل به این دوره عنوان \"موظفی موقتی\" اطلاق میشود.کشاورزان آزاد شدند و دولت میزان بسیار کمی از زمینهایی که بر روی آنها کار میکردند را با شرایط پرداخت اقساط 49 ساله به آنها فروخت. اما خوشحالی مردم از آزادی زیاد طول نکشید، چرا که این طرح نواقص زیادی داشت مردم آثار این تغییر را در زندگی خود احساس نمی کردند. به همین دلیل شورشهای فراوانی در گرفت، اما این شورش ها علیه تزار نبود، آنها علیه ملاکان شورش می کردند، چرا که معتقد بودند تزار قصد کمک به آنها را داشت، اما آنها اجازه این کار را ندادند. با مرگ الکساندر دوم آزادی کوتاه مدت دهقانان روسیه خاتمه یافت و آنها دوباره به رعیت مبدل شدند. بدین ترتیب پس از لغو نظام ارباب رعیتی در روسیه کشاورزان به مهم ترین چیزی که به دنبال آن بودند، یعنی زمین های خودشان، دست پیدا نکردند. اما به هر حال پایههای برچیه شدن آن در آینده بنا نهاده شد. الغای سرف داری تنها نخستین گام مورد نیاز برای اصلاح جامعه روسیه بود. مادامیکه یک فرمانروای خودکامه، یا صاحب تمام قدرت، و یک طبقه کوچک اشراف بر کشور تسلط داشتند، زندگی روسهای معمولی تغییر نمی کرد. شورش های دهقانی گروه رو به رشد رادیکال های جوان را به طرف اعتقاد به ناگزیر بودن انقلاب کشاند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(129, 49, '51. Па́вел I', NULL, '1754-1801', '1179-1133', '', NULL, 'پاول اول\r\n\r\nپاول اول تزار روسی، فرزند کاترین کبیر* است که پس از او به سلطنت رسید. دوران سلطنت پاول اول را گذاری بین سلطنت کاترین کبیر* و الکساندر اول* با اصلاحات لیبرال وی میدانند. پاول در سن 42 سالگی برتخت سلطنت نشست که بالاترین سن تاجگذاری را در میان تزارهای رومانوف دارد. نگرش وی به سیاست داخلی و خارجی با کاترین کبیر بسیار تفاوت داشت. به عنوان مثال او در آوریل 1797 به همراه همسرش تاجگذاری کرد، که این اولین تاجگذاری مشترک در تاریخ روسیه بود. در زمان سلطنت وی اصلاحاتی در جامعه به وجود آمد: تضعیف موقعیت اشراف، تعیین مجازات بدنی و مالیات برای اشراف، بهبود شرایط کشاورزان در جامعه، بهبود شرایط مسیحیان کاتولیک در روسیه؛ همچنین در زمینهی نظامی نیز با احداث پادگانها و واحدهای مهندسی و نقشه کشی نظامی، تعیین و تغییر لباسهای فرم، پرورش سگهای نظامی، اختصاص جوایز خاص و ... توانست نظم و انضباط ارتش را بهبود بخشد. تفاوت نگرش پاوِِل اول با کاترین کبیر* در سیاستهای خارجیاش، تاثیر بسزایی در روابط ایران و روسیه در زمان سلطنت وی میگذارد. ارتش روسیه که در زمان کاترین کبیر* به دستور وی درحال جنگ با ایران بر سر تصرف ایالات قفقاز بود، به دستور پاوِِِِل عقب نشینی کرد. او به سرعت به هر دو ژنرال (زوبُف و گودُویچ) خود دستور بازگشت از خاک ایران را داد و ارتش روسیه تمام مناطق اشغالی ایران و حتی منطقه گرجستان را هم تخلیه کرد. وی پنج سال با دستورات خاص و غیرقابل پیشبینی بر روسیه حکومت کرد. پاول اول تمام دستورات مادرش را لغو کرد و بعد از شکست ارتش روسیه از فرانسه از شیفتگان ناپلئون بناپارت شد. تصمیمات وی دولت بریتانیا را ترساند. آنها\r\n\r\nتوطئهای برای قتل تزار ترتیب دادند و با همراهی اطرافیان (از جمله الکساندر، ولیعهد وی، و درباریان) او را در سن 47 سالگی خفه کردند و به قتل رساندند. پس از مرگ پاول، تزار الکساندر 24 ساله به تخت نشست.\r\n\r\n52. Пе́рвая мирова́я война́ [1914-1918]\r\n\r\nجنگ جهانی اول [1204]\r\n\r\nنخستین جنگ در مقیاس جهانی که بین دو گروه از کشورها (متحدین و متفقین) روی داد. پس از ترور ارشیدوک فرانتس فردیناند در 28 جولای 1914 توسط یک صرب ملی گرا، امپراتوری اتریش-مجارستان به صربستان حمله کرد و روسیه به عنوان متحد سنتی صربستان شروع به آماده کردن نیروهای خود برای جنگ کرد. این امر باعث شد آلمان، متحد اتریش نیز برای جلوگیری از جنگ نابرابر به فرانسه، متحد روسیه حمله کند. حمله به فرانسه از طریق خاک بلژیک انجام شد و باعث شد که انگلستان حامی خاک این کشور نیز به آلمان اعلان جنگ کند. جنگ 4 سال به طول انجامید و قریب 10 میلیون نفر کشته برجای گذاشت. سرانجام با پیروزی متفقین درسال 1919م. و برگزاری کنفرانس صلح پاریس و امضای معاهده هایی بین کشورها جنگ به اتمام رسید. درخلال جنگ روسیه نیز وضعیت نابسامانی را تجربه کرد. نیروهای روس با تصور اینکه جنگ مدت زمان زیادی طول نخواهد کشید بدون آمادگی وارد جبهههای جنگ شده بودند، در حالیکه نیمی از آنها حتی سلاح نداشتند. شرایط جبههها از نظر دانش نظامی، غذا،سلاح و مهمات اصلا مناسب نبود.همین موضوع باعث شد که در اولین نبرد آنها با آلمانها که در تاننبرگ (شهری در لهستان) رخ داد 170 هزار سرباز روس کشته، زخمی و یا اسیر شدند. در طی این چهارسال به دلیل رسیدگی به جبهههای جنگ مواد غذایی در داخل کشورکاهش یافت، حمل و نقل دچارمشکل شد و شرایط بسیار نابسامانی در روسیه بهوجودآمد تا جایی که در سال 1917 شورشهایی برسر موادغذایی در سنت پترزبورگ به پاشد. جنگ جهانی اول، چهار امپراتوری را\r\n\r\nنابود ساخت: امپراتوری آلمان تاج و تخت را از دست داد و دولت جمهوری جایگزین آن شد، امپراتوریهای شکست خوردهی اتریش - مجارستان و امپراتوری عثمانی هر دو از هم گسیختند و امپراتوری روسیه نیز به دست انقلابیهای بلشویک افتاد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(130, 50, 'Перестро́йка', NULL, '1985-1991', '1370-1364', '', NULL, 'تجدید ساختار\r\n\r\nپِرِسترُیکا (تجدید ساختار) یک تغییر بزرگ در تاریخ شوروی* محسوب میشود که از سال 1985- 1991 (1370-1364ش.) رخ داده است. این رویداد در زمان ریاست جمهوری میخاییل گُرباچُف* رخ داده است. برخی این رویداد را عامل اصلی فروپاشی شوروی میدانند. از نظرگرباچُف برای رهایی از رکودی که در زمان بِرژِنِف به وجود آمده بود، دولت نیاز به بازسازی و اصلاح ساختارهای سیاسی، اجتماعی و اقتصادی داشت. هدف پِرِسترُیکا اصلاح و توسعهی شرایط اقتصادی و اجتماعی کشور، تجدید قوا در نظام سیاسی، افزایش روابط خارجی و شکوفایی صنعت بود. برنامهی پرسترُیکا در سه مرحله پیشنهاد شد: مرحلهی اول شامل شتاببخشیدن به توسعهی اجتماعی و اقتصادی (اوسکارنیه)، مبارزه با اعتیاد به الکل، تبدیل الگوی شتاببخشی به پرسترُیکا (تغییر ساختار)؛ شبیهسازی مفاهیم سرمایه داری (کاپیتالیستی) سود و مراکز سوددهی در نظام اقتصادی شوروی(خازراسچُت)، اعلام عمومی گلاسناست، استقلال و خصوصی سازی شرکتها؛ مرحلهی دوم شامل توسعهی کارآفرینی خصوصی و اصلاحات سیاسی؛ و مرحلهی سوم تعیین پست ریاست جمهوری و اصلاح بازار اقتصادی. پس از اجرای مرحلهی دوم کشور به دو گروه کمونیست و دموکرات تقسیم شد که باعث ایجاد تنش در محیط اجتماعی و کنترل ناپذیری فرایند پرسترُیکا شد. در این دوران بسیاری از زندانیان زمان استالین* آزاد شدند. آثار ادبی که توقف چاپ شده از جمله آثار سُلژنیتسین دوباره چاپ شدند. برنامههای انتقادی مانند \" دیدگاه- وِزگلیات\" در تلویزیون شروع به پخش شد و روزنامههای منتقدی همچون \"استدلالها و حقایق\" چاپ شدند. بسیاری از فیلم هایی که قبلا پخش آنها ممنوع شده بود مانند \"قلب سگی\" دوباره به روی پرده رفتند و حکومت درهای انتقاد از خود را گشود. گُرباچُف برای از بین بردن تحریمها و بهبود روابط خارجی با غرب امتیازات زیادی را به آمریکا داد. وی در ملاقاتی که در سال 1989م. (1368ش.) با\r\n\r\nریگان رئیس جمهور آمریکا داشت قرارداد کاهش تسلیحات نظامی و خروج نیروهای نظامی روسیه از افغانستان را امضا کرد. مرحلهی دوم که نتیجهی آن تبدیل کشور به یه کشور سوسیال دموکرات بود، محقق نشد. تناقضات در مرحلهی دوم باعث شد که جمهوری ها اعلام استقلال کنند. در سال 1990 (1369م.) لیتوانی خروج خود را از اتحاد جماهیر شوروی اعلام کرد و در همان سال سمت رئیس جمهور برای اتحاد جماهیر شوروی با رای مستقیم مردم انتخاب شد. اما این اصلاحات هیچ کدام نتایج مثبتی دربرنداشت. پیامدهای مرحلهی سوم فرایند \"پرسترُیکا\" کودتای سال 1991 (1370ش.) بود که به دلایل سیاسی، اجتماعی و اقتصادی منجر به فروپاشی اتحاد جماهیر شوروی شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(131, 51, 'Пётр I (Вели́кий)', NULL, '1672-1725', NULL, '', NULL, '[1103-1151] پتر اول (کبیر)\r\n\r\nپتر اول معروف به پتر کبیر تزار روسی و مشهورترین نماینده خانواده رمانف* است. پتر اول نوه میخاییل*، اولین تزار* از سلسله رمانف* است. او در ده سالگی به عنوان تزار* انتخاب شد، اما در واقع خواهر بزرگترش، سوفیا، برکشور حکومت می کرد. در سال 1689م. (1067ش.) قدرت به پتر هفده ساله رسید. او مانند بسیاری از اشراف در خانه دوران تحصیل را گذراند و در سال 1697م. (1075ش.) به صورت ناشناس راهی اروپا شد تا به عنوان یک متخصص فنی ساده با نام پتر میخایلف تحصیل کند. او در رشته علوم دریایی، توپخانه و کشتی سازی تحصیل کرد و برای مدتی در هلند، آلمان و انگلستان مشغول به کار شد. در این مدت او همواره به دنبال جذب صنعتگران ماهر برای فعالیت در روسیه بود و توانست پس از پادشاه شدن، یک ارتش منظم و یک ناوگان با سلاح ها و توپخانه های مدرن در زمان خود ایجاد کند. او شهر سنت پترزبورگ را بنا نهاد که به مدت دو قرن پایتخت روسیه بود. در\r\n\r\nزمان او جنگ با چارلز دوازدهم پادشاه سوئد که برای تصرف اوکراین آمده بود در گرفت. این جنگ با پیروزی روسها به پایان رسید و چارلز دوازدهم به ترکیه گریخت. در نتیجه این پیروزی، روسها لهستان را آزاد وکشورهای حوزهی دریای بالتیک را فتح کردند. در سال 1721م. (1099ش.) پتر لقب امپراتور* را برگزید و در نتیجهی آن روسیه به یک امپراتوری تبدیل شد. پتر مرزهای روسیه را از شمال دریای بالتیک تا جنوب دریای آزوف گسترش داد. او روسیه را در مسیر اروپایی شدن قرار داد و اصلاحات اقتصادی و اداری زیادی در کشور ایجاد کرد. اصلاحات پتر به تقویت دولت متمرکز کمک کرد. در طول سالهای سلطنت وی، تعداد کارخانه ها ده برابر شد؛ سازمانها و وزارتخانه های مختلفی ایجاد شد؛ نقش کلیسا در تصمیم گیری های دولتی کاهش یافت؛ پایه و اساس آموزش نظاممند در روسیه ایجاد و مدارس و موزه های بسیاری افتتاح گردید. در دوران حکومت پتر همه فرزندان اشراف ملزم به گذراندن دوران مدرسه شدند و بسیاری از نجیب زادگان برای تحصیل به اروپا اعزام شدند .پوشکین درباره او نوشت: \" هم یک دانشگاهی، هم یک قهرمان، هم یک دریانورد و هم یک نجار بود؛ او در واقع یک کارگر همیشگی بود که با تمام روح و جان خود بر تخت سلطنت تکیه زده بود.\" شخصیت پترگرم و تندخو بود، تجمل را دوست نداشت، در خانهای متوسط زندگی می کرد، مستبد نبود و مردم عادی را دوست داشت. پتر اول در پنجاه و سه سالگی درگذشت و پس از مرگ او، همسرش کاترین اول ملکه شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(132, 52, 'Подкула́чник (подкула́чни́)', NULL, NULL, NULL, 'پادکولاچنیکی', NULL, 'واژهای است برای خطاب به طرفداران کولاکها*که در برابر اشتراکی کردن مزارع توسط استالین مقاومت کردند. این گروه شامل کشاورزان متوسط و فقیری میشد، که ترجیح میدادند اختیار مزرعه کوچک خود را در دست داشته باشند و به صورت رعیت دولت در نیایند. این گروه از کشاورزان نیز همانند کولاکها توسط حکومت مرکزی قلع و قمع شدند\r\n\r\n56. Потёмкин-Таври́ческий, Григо́рий', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(133, 53, 'Алекса́ндрович', NULL, '1739-1791', NULL, '', NULL, 'گریگوری الکساندرویچ پاتیُمکین تاوریچسکی [1169-1117]\r\n\r\nگریگوری الکساندرویچ پاتیُمکین تاوریچسکی در سال 1739 م. (1118ش.) در اسمُلِنسک چشم به جهان گشود. وی یکی از سیاستمداران و نظامیان محبوب دربارکاترین کبیر*بود. او بارها درسیاست خارجی از منافع روسیه دفاع کردو در داخل کشور نیز خدمات بسیاری انجام داد و در سمتهای فراوانی فعالیت داشت: عضو شورای دربارشاهنشاهی، فرماندهی ناوگان جنگی با درجه سرهنگ دومی، فرمانده عالی ارتش زره پوش، فرمانده سپاه سواره نظام، معاون رئیس دانشکده نظامی؛ وی به سرکوب قیام پوگاچف کمک کرد و یک هنگ از سربازان قزاق وفادار برای دفاع از میهن تشکیل داد. او ازحامیان خدمت سربازی بود اما برای آن شرایط استخدامی و حقوق تعریف کرد. یکی از بنیانگذاران ناوگان دریای سیاه بود و آغازگر هیات دریاداری دریای سیاه بود. خدمات بیشائبه وی تا حدی پیش رفت که سرزمین کریمه و لقب کنیاز به وی اعطا گردید. و تا پایان عمر یکی از نزدیکترین، فداکارترین و بانفوذترین همکاران امپراتریس محسوب میشد. وی در سال 1791م. (1169ش.) در حالیکه از مذاکرات صلح رومانی باز میگشت براثر تب درگذشت.\r\n\r\n57. Ра́зин, Степа́н (Стенька) Тимо́феевич', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(134, 54, '', NULL, '1630-1671', '1049-1008', 'استپان تیموفیویچ رازین', NULL, 'استپان تیموفیویچ (استنکا) رازین سردار قزاق و رهبرنیروهای قزاق در قیام کشاورزان علیه حکومت مرکزی است. قیام دهقانان به رهبری او در سال 1671م. (1050 ش.) و با خیانت قزاقها از ترس از دست دادن آزادی و خودمختاری، توسط نیروهای تزار سرکوب شد. وی را در 6 ژوئن 1671 (16خرداد 1050) سر بریده و سر او را بر نیزه کردند. او در تاریخ روابط ایران و روسیه به واسطهی تصمیم به فتح قسمت های ایرانی دریای خزردر سالهای 1667-1669م. (1046-1048ش.) شهرت دارد. وی با نیروهای خود به سمت شمال ایران حرکت کرد، اما هنگامیکه دولت روسیه از این تصمیم باخبرشد، به او دستور بازگشت به روسیه را داد. رازین به فرمان تزار توجهی نکرد و این سرپیچی به نبرد ارتش تزار با نیروهای او درآستراخان ختم شد. باوجود کشته شدن بسیاری از نیروهایش، رازین به راه خود ادامه داد و شهرهای دربند و باکو را به محاصره درآورد، همچنین در شهرهای رشت و فرح آباد (ساری) به قتل و غارت و تجاوز پرداخت. در منابع آمده است که وی پس از آن جهت اعلام وفاداری و اخذ اجازه اقامت در ایران نزد شاه سلیمان صفوی رفت، اما شاه برای جلوگیری از جنگ بین ایران و روسیه درخواست وی را ردکرد. فلکلورها و آثار ادبی روسی سخن از عشقی میگویند که بین رازین و شاهدخت ایرانی بوده است. از جمله ی آنها میتوان به شعر \" صخره استپان رازین – (Утес Степана Разина\" اثر آ.آ. ناوروتسکی و \"из-за острова на стрежень- از پشت جزیره به سوی رود خروشان \" اثر د.ن. سادونیکوا اشاره کرد. او نهایتا برای اعلام وفاداری به نیروها و سرزمین خود و رود ولگا، معشوقهی خودرا درحالی که میزان زیادی طلا، جواهرات و الماس همچون ملکه به او آویخته بود با دست های بسته به درون ولگا انداخت.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02');
INSERT INTO `historical_terms` (`id`, `sort_index`, `headword_ru`, `stress`, `date_gregorian`, `date_solar`, `equivalent_fa`, `qr_code`, `interpretation`, `short`, `definition`, `history`, `image`, `created_at`) VALUES
(135, 55, '58. Распу́тин, Григо́рий Ефи́мович', NULL, '1869-1916', NULL, '', NULL, 'گریگوری یفیماویچ راسپوتین [1294-1247]\r\n\r\nگریگوری یفیماویچ راسپوتین در 21 ژانویه 1869 (2بهمن 1247) در روستای پاکرُفسکایه یکی از روستاهای سیبری به دنیا آمد. براساس برخی از منابع از آنجایی که در روستا مدرسه نبود وی درکودکی خواندن و نوشتن نمیدانست. طبق گفتههای هم روستاییانش او چشم بصیرت داشت، مثلا اگرکسی در روستا دزدی میکرد، میتوانست بگوید دزد چه کسی است و آن شیء را کجا قرار داده. با این وجود وی وجهه خوبی در در روستا نداشت. او در 19 سالگی ازدواج کرد و 3 فرزند داشت. در سن 28 سالگی شروع به زیارت صومعه های روسیه،اوکراین، اورشلیم کرد و در سال 1904م. (1282ش.) برای اولین بار وارد سنت پترزبورگ شد. کم کم مردم شهر فهمیدند که شفادهندهی سیبریایی به شهر آمده، این شهرت تاجایی پیش رفت که او را برای درمان فرزند نیکلای دوم* به دربار دعوت کردند، او توانست بیماری هموفیلی شاهزاده را درمان کند. این عمل وی باعث نفوذش در دربار شد، و به هنگام جنگ جهانی اول که شاه در جبههها بود و همسرش الکساندرا در پایتخت، راسپوتین کاملا در اداره امور مملکت دخالت میکرد،به تمام دوستان نزدیکش سمتهای دولتی داد و تاجایی که میتوانست با حرف هایش الکساندرا همسر پادشاه را تحت تاثیر قرار می داد تاجایی که در طول یکسال 4 نخست وزیر در روسیه عوض شد. هرج و مرجی که او در روسیه ایجاد کرد بود باعث خشم همهی درباریان شده بود، بههمین دلیل یوسُپُف که خود از خاندان سلطنتی بود تصمیم به قتل او گرفت. اورا به مهمانی دعوت کردند و در غذایش سم ریختند. اما بهگفته حاضرین در جمع سم بر روی او اثر نکرد و یوسپف اورا با گلوله زد. او نه تنها در آن لحظه نمیمیرد بلکه تا خیابان را راه می رود. نهایتا اورا به رودخانه نوا میاندازند. با اینکه تعداد افراد حاضر در این قتل زیاد بوده است اما متاسفانه اطلاعات دقیقی از نحوهی مرگ او در دست نیست، برخی میگویند پزشکی که سم را به آنها داده بود نهایتا به خاطر قسم بقراط منصرف میشود وپادزهر در غذا می ریزد. در کل زندگی و مرگ راسپوتین پر است از راز و رمز های فراوان که هنوز هیچ منبعی به طور دقیق نمیتواند از آن صحبت کند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(136, 56, 'Ре́штский Догово́р', NULL, '1732', '1110', 'عهدنامه رشت', NULL, 'قراردادی بین ایران و روسیه است که در مورد فعالیت های نظامی مقابل ترکیه می باشد. در زمان پادشاهی شاه عباس سوم و نایب السلطنگی نادرشاه که با سلطنت آناایوانونا برادرزاده پترکبیر* در روسیه همزمان بود، تغییرات مثبتی در روابط ایران و روسیه به وجود آمد. این روابط مثبت منجر به امضای عهدنامهی رشت در تاریخ 21 ژانویه 1732 (1 بهمن 1110) (در شهر رشت) شد. طبق این قرارداد روسیه نواحی مازندران، گیلان و استراباد را به ایران بازگرداند و ایران متعهد شد که امتیاز تجاری به روسیه بدهد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(137, 57, '60. Рома́нов,Михаи́л Фёдорович', NULL, '1596-1645', '1024-975', 'میخاییل فئوداراویچ رمانُف', NULL, 'پادشاه روسی ملقب به میخاییل اول و نخستین فرمانروای خاندان رمانُف بود که تا سال 1917م. (1296 ش.) بر روسیه حکومت کردند. در زمان دشواری* و پس از درگذشت باریس گادونُف* دوباره مشکلات برسر جانشینی آغاز شد و عدم توافق اشراف و درباریان باعث شد که دولت سوئد و لهستان به فکرحمله به روسیه بیفتند و نهایتا لهستان موفق شد مسکو پایتخت روسیه را تسخیرکند. آنها به دنبال زمینه سازی برای انتصاب فرزند پادشاه لهستان به عنوان تزارمسکو بودند. دراین شرایط بود که روسها برای جلوگیری از رهبری یک پادشاه کاتولیک برخود، گردهم آمدند و میخاییل رمانُف نوهی 16 سالهی خواهر ایوان مخوف را به پادشاهی برگزیدند. وی با توجه به شرایط سنی نقشی در انتخاب خود به عنوان تزار نداشت و حتی از این انتخاب بی خبر بود. شروع حکومت برای میخاییل اول با مشکلات متعددی همراه بود؛ خزانه خالی، حملات قزاقها، سرزمینهای غارت شده، از دست دادن نُوگاراد که توسط سوئدیها تسخیر شده بود، از جمله مشکلاتی بودند که باید فورا برطرف میشدند. دولت روسیه تصمیم گرفت که از کشورهای ثروتمند آن زمان هلند، انگلستان و ایران وام بگیرد تا بتواند هرچه سریعتر این مشکلات را حل کند. و نهایتا زمانی که پدر او از اسارت لهستان آزاد شد و به کشور بازگشت، زمام امور را در دست گرفت. در زمان او آتشبس مابین کشورهای مشترک المنافع اعلام شد، صلح با سوئد صورت گرفت و قرارداد عدم تجاوز از سوی کریمه امضا شد. میخاییل یکم 49 سال زندگی کرد حاصل آن 10 فرزند بود که باعث تثبیت قدرت سلسله ی نوپای رمانُف بودند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(138, 58, 'Рома́новы (Дом Рома́новых)', NULL, '1613-1917', NULL, '', NULL, '[ 1296-991]خاندان رُمانُفها\r\n\r\nسلسلهی رُمانُفها در سال 1613م. و با شروع سلطنت میخاییل رُمانُف پایهگذاری شد. حکومت رُمانُفها بر روسیه با اتفاقات بسیاری از جمله اروپایی شدن این کشور، تبدیل آن به امپراتوری (Петр I →)، شکست نیروهای ناپلئون*، انحلال نظام ارباب رعیتی* همراه بود. سلطنت این خانواده بر روسیه در سال 1917م. (1295ش.) با روی کار آمدن بلشویکها و کنارهگیری نیکلای دوم* از سلطنت به پایان رسید. تزارها و امپراتورهای این خاندان عبارتند از: میخاییل فئوداراویچ*، آلکسی میخایلویچ، فئودار آلکسیویچ، سوفیا آلکسیونا، ایوان الکسییویچ، پتر اول*، کاترین اول*، پتر دوم ، آنا ایوانونا، آنا لئاپُلداونا، یِلیزاوتا پتروونا، پتر سوم، کاترین کبیر*، پاول اول*، الکساندر اول*، نیکلای اول، الکساندر دوم، الکساندر سوم، نیکلای دوم*.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(139, 59, 'Русско-японская война', NULL, '1904-1905', NULL, '', NULL, '[1283-1282] جنگ روسیه و ژاپن\r\n\r\nجنگ میان روسیه و ژاپن که بر سر منطقهی پورت آرتور و شبه جزیرهی منچوری (شبه جزیره لیائودونگ) درگرفت. پیش زمینهی این جنگ مربوط به نخستین جنگ چین و ژاپن می باشد که در سالهای 1895-1894م. (74-1273ش.) اتفاق افتاد. پس از آن جنگ ژاپن شبه جزیره لیائودونگ را به دست آورد و روسیه به عنوان متحد فرانسه و آلمان، ژاپن را مجبور به ترک این قسمت از خاک چین کرد. در سال 1896، پیمان روسیه و چین در مورد اتحاد دفاعی علیه ژاپن منعقد شد. چین به روسیه امتیاز اعطای راه آهن از چیتا به ولادیواستُک از طریق منچوری (شمال شرقی چین) را داد و آنها در سال 1897 م. (1276ش.) شروع به ساخت خط راه آهن معروف به راه آهن چین شرقی کردند. در سال 1898 روسیه قسمت جنوبی شبه جزیره لیائودونگ ، موسوم به منطقه پورت آرتور را به مدت 25 سال اجاره کرد. از مارس 1898، این بندر به پایگاه ناوگان روسیه تبدیل شد و همین امر منجر به تشدید مناقشات بین ژاپن و روسیه شد. در نتیجه در سال 1905- 1904 (1283-1282ش.) حملهی ژاپن به ناوگان دریایی روسی مستقر در منطقهی پورت آرتور منچوری آغاز شد. ژاپن توانست با پشتیبانی نظامی انگلستان نیروهای روسی را شکست دهد، شکستی که دور از انتظار نیروهای روسی بود.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(140, 60, 'Русь', NULL, NULL, NULL, 'روس باستان', NULL, 'روس باستان اصطلاحی است که به دو دورهی تاریخی حکومت روس کییفی و مسکو اشاره دارد. روس کییفی نام دولت قرون وسطایی اروپایی بود که در اواخر سدهی نهم میلادی تشکیل شد و پس از حملهی مغولها از میان رفت. شکل اولیهی نظام سیاسی روسها، شاهزادهنشینی نام داشت. مرکزیت این شاهزادهنشینی در ولیکی نُوگاراد* قرار داشت. در سال 882 م. وایکینگها شهر کییف را از تصرف خزرها بیرون آوردند و آن را پایتخت روس کییفی نمودند. این دولت در سدهی یازدهم میلاددی به اوج خود رسید و مرزهایش از جنوب تا دریای سیاه، از شرق تا رودخانهی ولگا، از غرب تا پادشاهی لهستان و لیتوانی گسترش یافت. اوج شکوفایی روسکییفی در زمان فرمانروایی ولادیمیر مقدس*و پسرش یاراسلاول اول بود که روسها مسیحیت را پذیرفتند و نخستین قانون به یکی از زبانهای اسلاوی شرقی به نام روسکایا پراودا پدید آمد. فرمانروایان روس کییفی از تبار نروژیهای باستان و گروهی از وایکینگها بودند که بر اکثریتی از اسلاوها فرمان می راندند. یکی از نقص های دوران حکومت کییف عدم وجود نظم سیاسی و اجتماعی و ارتباط میان ادوار گذشته و زمانهای پس از آن بود که باعث سقوط و انحطاط روس کیفی شد. و نهایتا دولت روسکیفی با حملات مغولها به طور کامل از میان رفت. تجزیه اقتدار سیاسی توسط شاهزادگان و از میان رفتن اهمیت تجاری کییف که در مسیر اتصال شرق و غرب قرار گرفته بود مراحل پایانی این دوره را مشخص میسازد. در دوران حملات مغولها، مسکو شهر کوچکی در شاهزاده نشین ولادیمیر بود. در سال 1325 مسکو به مرکز سراسقفی کلیسای ارتدکس تبدیل شد. از آن زمان به بعد منافع مسکو و کلیسای ارتدکس به شدت در هم آمیخت.کلیسا با بهرهگیری از قدرت معنوی و اقتصادی و نیز جایگاه ویژه خود که مورد حمایت مغولها بود ( زمینهای کلیسا و کشیشان از همهی محدودیتها و نیز پرداخت مالیات معاف بودند) از اهداف حاکمان مسکو حمایت می کرد. یکی از عوامل مهم در پیشرفت این شهر جایگاه پر اهمیت\r\n\r\nمسکو در شبکه رودخانهها بود. سفر از مسکو به دریاهای بالتیک، سفید، کارا، سیاه و خزر در مسیر آبی صورت میگرفت. همین امر جایگاه مسکو را چه در جنگ و چه در تجارت مستحکم میساخت.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(141, 61, '64. Рю́рик', NULL, '830-879', '257-208', 'روریک', NULL, 'روریک اولین پادشاه روس باستان و موسس سلسلهی روریکویچ* است. رهبران قبایل اسلاو شرقی درزمان گذشته کنیاز* نامیده می شدند. بر اساس افسانهها معروف ترین کنیاز شهر نُوگاراد گاستامیسل بود. دختر او اومیلا با کنیاز اسکاندیناویایی ازدواج کرد و پسری به نام روریک* را به دنیا آورد. در سال 859 م. (239ش.) ، اهالی نُوگاراد ، به دنبال اجتناب از درگیریهای داخلی، نزد روریک رفتند و از او درخواست کردند که فرمانروایی شهر را برعهده بگیرد. روریک از سال 862 م. (241ش.) پادشاه نُوگاراد شد. این واقعه آغاز حکومت روس باستانُ و سلسله ی روریکویچ* در روسیه شد. دو سال بعد، همکاران روریک اسکولد و دیر کیف را اشغال کردند و آن را از خراج خزرها آزاد کردند. در سال 879م. (257ش.)، روریک درگذشت و قدرت را به خویشاوند خود آلگ منتقل کرد و پسر کوچکش ایگور را به او سپرد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:02'),
(142, 62, '.Рю́риковичей', NULL, '862-1584', '962-240', '', NULL, 'خاندان روریکُویچ\r\n\r\nتاریخ روسیه باستان *با سلطنت روریک* آغاز میشود. در آن زمان، اتحادیههای قبایل اسلاوهای شرقی در قلمرو روسیه دارای تمام نشانه های تشکیل یک دولت مرکزی بودند. از مشهورترین حاکمان آن زمان میتوان به کی که در قرن 5 کییف* را تاسیس کرد و گاستِمیسل که در قرن 9 اتحادیه اسلاوها را در اطراف نووگاراد* اداره میکرد، اشاره کرد. در سال 859 م. (237ش.) اهالی نوگاراد* به دنبال اجتناب از درگیریهای داخلی از روریک درخواست کردند که حاکم آنها شود و او از سال 862 م. (240ش.) در آنجا مستقر شد. در سال 879 م. (257ش.) روریک* درگذشت و قبل از مرگش قدرت را به خویشاوند خود آلگ منتقل کرد و پسر کوچکش ایگور را به او سپرد. روس باستان در آن زمان توسط همسایگان جنگجو محاصره شده بود. از شمال قبایل نورمن و از شرق و جنوب خزرها و پچنگ ها به آن حمله میکردند. زمانی که قدرت به دست شاهزاده سویتاسلاو ایگُرویچ نوه روریک رسید، وی در راستای سیاستهای خود درجهت تقویت روسیه، به جنگ جنگجویان پِچِنِگ رفت و توانست آنها را شکست دهد. در زمان سلطنت پسرسویتاسلاو، شاهزاده ولادیمیر مقدس*، مسیحیت به عنوان دین رسمی معرفی شد. در زمان حکومت او آموزش و پرورش گسترش یافت و معابد ساخته شدند. وی که از حاکمان بزرگ روسیه باستان به شمار می رود، فعالیتهای چشمگیری از جمله تثبیت و تقویت جایگاه این کشور، تاسیس شهرهای جدید و پایه گذاری دین و فرهنگ مسیحیت در این سرزمین را انجام داد. روس باستان در دوران فرمانروایی پسر\r\n\r\nولادیمیر مقدس*، یاراسلاو حکیم، به رفاه بیسابقه ای دست یافت و روابط بین المللی آن تقویت شد. یکی از بزرگترین رویدادها در زمان حکومت یاروسلاو حکیم ایجاد مجموعه قوانین \"حقیقت روسیه\" بود. وی قبل از مرگش در سال 1054 م. (432ش.) قلمرو فرمانروایی خود را بین پنج پسر و نوه اش ولادیمیر ماناماخ* تقسیم کرد. در نتیجه کییف* اهمیت اصلی خود را از دست داد، قلمروهای مستقل پدید آمدند که هر کدام توسط یکی از افراد خاندان روریکوویچ اداره میشد. در سال 1147 م. (525ش.) یوری دالگاروکی پسر ولادیمیر ماناماخ مسکو را بنا نهاد. یک قرن بعد در سال 1223م. (601ش.) حملهی مغول* صورت گرفت و روسها شکست سختی را متحمل شدند. مغولها بیش از 200 سال در روسیه ماندند و این کشور را تضعیف کردند. آلمانی ها و سوئدی ها با بهرهگیری از ضعف روسیه، همزمان از شمال به مرزهای این کشور حمله میکردند و نبردهایی از جمله نبرد نوا* درگرفت. پس از گذشت 200 سال و با روی کار آمدن ایوان سوم و افزایش قدرت پایتخت پادشاه از دادن خراج به مغولها امتناع کرد. خان مامای (خان مغول) تصمیم گرفت روسها را مجازات کند و در سال 1378م. (756ش.) لشکر خود را به روسیه فرستاد، اما آنها توسط شاهزاده مسکو* دیمیتری ایوانوویچ شکست خوردند. در سال 1380 م. (758ش.) خان مامای در راس یک ارتش جدید و حتی بزرگتر به روسیه حمله کرد و نبرد کولیکُف* اتفاق افتاد و در نتیجه ارتش خان مامای به کلی شکست خورد. وحدت کامل سرزمین های روسیه به دوران واسیلی سوم (1505-1533م.، 883-911ش.) برمی گردد. سپس سرزمین پسکوف و امپراتوری ریازان به مسکو پیوستند و شهر باستانی اسمولنسک از لیتوانی باز پس گرفته شد. در دوران زمامداری این خاندان وسعت سرزمین روسیه افزایش قابل توجه ای یافت. نقطه ی اوج این گسترش در زمان ایوان سوم اتفاق افتاد که با پنج برابر شدن قلمرو روسیه همراه بود. انتخاب نشان عمومی عقاب دو سر، وضع قوانین یکسان برای کل کشور و ایجاد قانون برده داری از دیگر اتفاقات مهم دوران حکومت ایوان سوم هستند پس از مرگ فئودور پسر ایوان مخوف*سلسلهی روریکویچ به پایان رسید و پس از یک دوره آشوب* خاندان رومانف* سلطنت خود را بر امپراتوری روسیه آغاز کردند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(143, 63, '66.Са́нкт-петербу́ргский (мирный) догово́р', NULL, '1723', NULL, '', NULL, '[1102] عهدنامهی سنت پترزبورگ\r\n\r\nعهدنامه ای که در تاریخ 12 سپتامبر 1723 (21 شهریور 1102) بین دولت شاه تهماسب دوم (صفوی) و دولت پترکبیر* امضا شده است. براساس این عهدنامه دولت ایران تمامی مناطق قفقاز جنوبی وغرب دریای خزر یعنی داغستان، شیروان، مازندران، گیلان و استرآباد را به دولت روسیه واگذار میکرد و در ازای آن دولت پتر متعهد میشد از ایران در برابر شورشیان افغان حمایت کند. شاه تهماسب دوم به محض اطلاع از مفاد این معاهده آن را بی اعتبار خواند و اعلام کرد که اسماعیل بیگ* بدون اجازه او این قرارداد را امضا کرده است. اما با ورود ارتش عثمانی به خاک ایران و سخت تر شدن اوضاع برای باقی مانده نیروهای شاه تهماسب دوم مجبور به پذیرش رسمی این معاهده شد.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(144, 64, '67.Са́нкт-петербу́рг', NULL, NULL, NULL, 'سنت پترزبورگ', NULL, 'این شهر در تاریخ 27 مه 1703 (6 خرداد 1082) تاسیس شد. پتر* شهر را به نام پترمقدس نامید، کسی که از آموزههای مذهبی او بهره میجست. سنت پترزبورگ پایتخت امپراطوری روسیه شد و تا سال 1918 م. پایتخت باقی ماند. روسیه با هدف دسترسی به دریای بالتیک 200 سال بر سر این زمین با سوئد جنگید و در نهایت در زمان پتر کبیر به این مهم دست یافت. پتر برای حفاظت از شمال روسیه تصمیم گرفت قلعه و بندری بر روی رودخانه نوا که به دریای بالتیک می ریزد بسازد. با تاسیس این شهر فرصت ارتباط با اروپا از طریق دریای بالتیک فراهم شد. به همیندلیل سنت پترزبورگ را «پنجره رو به اروپا» مینامند. همچنین این بندر روسیه را به دریای سیاه نیز متصل میکردکه برای توسعه اقتصاد کشور نقش بسیارمهمی را ایفا میکرد. پتر با تاسیس این شهر پایتخت را از مسکو به سنت پترزبورگ منتقل کرد. در طول تاریخ روسیه نام این شهر چندین بار دچار تغییر شد. در سال 1914م. با تغییر ریشه آلمانی، آن را پتروگراد (شهرِ پتر) نامیدند. این شهر پس از مرگ لنین*، رهبر انقلاب اکتبر*، درسال 1924 م. لنینگراد* نامیده شد و در سال 1991م. به نام اولیه خود یعنی سنت پترزبورگ بازگشت.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(145, 65, '68. Сму́тное вре́мя', NULL, '1598-1613', NULL, '', NULL, 'دوران آشوب[991-976]\r\n\r\nدرسال های 1603-1602م. (982-981 ش.) سرمای وحشتناک محصولات کشاورزی را از بین برد و مردم برای زنده ماندن دست به قتل و غارت می زدند. این درحالی بودکه دولت روسیه نیز وضعیت نابسامانی داشت. پس از مرگ فئودور پسر ایوان مخوف* آخرین پادشاه سلسلهی روریکویچ* درسال 1598م. (977 ش.) به دلیل نداشتن جانشین شوهر خواهر وی باریس گادونُف* تزار* شده بود. با فزونی یافتن مرگ و میر ناشی از قحطی، گادونُف* می خواست مواد غذایی موجود در انبارهای دولتی را بین نیازمندان تقسیم کند. اما از آنجاییکه اشراف و درباریان او را به عنوان تزار به رسمیت نمی شناختند به فرمان های او عمل نمی کردند و از انجام هرگونه عملی که موجب افزایش محبوبیت وی در میان مردم می شد جلوگیری میکردند. این قحطی 15 سال به طول انجامید و به گفتهی مورخان تنها در مسکو بیش از یکصد هزار نفر جان خود را از دست دادند.\r\n\r\n69.Сою́з Сове́тских Социалисти́ческих Респу́блик', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(146, 66, 'اتحاد جماهیر شوروی سوسیالیستی]1370-1301 [', NULL, NULL, NULL, '(СССР)[1922-1991', NULL, 'اتحاد جماهیر شوروی سوسیالیستی در سال 1922م. (1301ش.) پس از پیروزی بلشویکها بر دولت موقت به وجود آمد. این اتحاد از این نظر حائز اهمیت است که به واسطهی آن کشوری با وسعت 22 میلیون کیلومتر مربع در نقشهی جهان ظاهر شد که 6/1 کرهی زمین را در بر میگرفت. جمهوریهای بلاروس، اوکراین، روسیه و قفقاز جنوبی در 29 دسامبر 1922 (1301 ش.) پیمان ایجاد اتحاد جماهیر شوروی را امضا کردند. از دلایل ایجاد دولت جدید میتوان به جلوگیری از دخالت کشورهای دیگر، انزوای اقتصادی از سوی کشورهای دیگر و نیاز به متمرکز سازی توان دفاعی کشور را نام برد. اولین کشورهایی که اتحاد جماهیر شوروی را به رسمیت شناختند عبارت بودند از: افغانستان، آلمان، ایران، مغولستان، لهستان، فنلاند و ترکیه. در سال 1924م. (1303ش.) قانون اساسی اتحاد جماهیر شوروی سوسیالیستی به تصویب رسید. ایجاد این اتحاد باعث بازیابی سریع اقتصاد نابود شده در جنگ داخلی شد.\r\n\r\nبدین ترتیب، شوروی به یکی از ابرقدرتها در عرصه بینالمللی تبدیل شد که در بسیاری از زمینههای نظامی و صنعتی با کشورهای غربی در رقابت بود، عنوان دومین کشور سازندهی سلاح هستهای در دنیا را به خود اختصاص داد و موفق به ارسال نخستین ماهواره و پس از آن نخستین انسان به فضا شد. این کشور در ۲۵ دسامبر ۱۹۹۱(1370ش.) با استعفای میخاییل گرباچُف* و اعلام استقلال دوازده جمهوری تشکیل دهنده منحل شد و حقوق و تعهدات آن به جمهوری فدراتیو روسیه به ارث رسید.\r\n\r\n70. (Стали́н), Ио́сиф Виссарио́нович Джугашви́ли', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(147, 67, '', NULL, '1879-1953', '1332- 1258', 'یوسف ویساریوناویچ جوکاشویلی (استالین)', NULL, 'ایوسف ویساریوناویچ استالین (جوکاشویلی) در 21 دسامبر 1879 ( 30 آذر 1258) در شهر گوری گرجستان متولد شد. گرجستان در آن زمان جزئی از خاک روسیه بود. او در سال 1894 از مدرسه الهیات گوری فارغ التحصیل شد و در همان زمان وارد حوزهی علمیهی ارتدکس تفلیس شد. در آگوست 1898م. (30 مرداد 1277) به حزب سوسیال دموکرات کارگری روسیه پیوست و در سال 1899 م. به دلیل شرکت در محافل مارکسیستی از حوزه علمیه اخراج شد. وی در دوران زندگی خود بارها به دلیل فعالیت های سیاسی زندانی و تبعید شد، و بارها توانست با تغییرچهره و نام فرار کند و در مناطق مختلف به فعالیت های حزبی خود ادامه دهد. وی قبل از بازگشت لنین فعالیتهای کمیته مرکزی وکمیته بلشویکهای سنت پترزبورگ را هدایت میکرد. انتصاب استالین در سال 1922م. (1301ش.) به عنوان دبیر کمیته اجرایی حزب نقش بسزایی در شکست رقبا و انتخاب او به عنوان رهبر پس از لنین*\r\n\r\nداشت. در زمان رهبری وی صدها نفر در گروه \" دشمنان مردم\" قرار گرفتند و تیرباران شدند. تصفیهیخونین* عنوانی بود که به کشته شدن بسیاری از دانشمندان، متخصصان، رهبران نظامی و شهروندان اطلاق شد. سرکوبهای آن زمان جان میلیونها نفر را گرفت. همزمان با این وقایع، روند مدرنیزه شدن کشور نیز در حال اجرا بود. با سیاست سختگیرانهی استالین، سوسیالیسم با سرعت بیشتری ساخته شد. همهی منابع در اختیار توسعهی صنعتی کشور قرار گرفتند. برنامهی پنج سالهی توسعه تبدیل به قانون و لازم الاجرا شد. به واسطهی این که کشور فاقد متخصصان کافی برای به سرانجام رساندن این برنامه بود، از متخصصان خارجی جهت آموزش کارگران و مهندسان شوروی دعوت شد. در پنج سالهی نخست در کشور حدود 1500 شرکت بزرگ احداث و ابزارها و ماشین آلات جدید مانند هواپیما، اتومبیل، ماشین آلات کشاورزی و صنعتی ساخته شدند.در نتیجهی این اقدامات اتحاد جماهیر شوروی تا سال 1941 م. به زیرساختهای صنعتی قدرتمندی دست یافت، که بدون آن تامین سلاح ارتش سرخ در جنگ کبیر میهنی* غیرممکن بود. اراده و استقامت آهنین استالین در پیروزی مردم شوروی در جنگ بزرگ میهنی نقشی عظیم ایفا کرد. وی حتی در خطرناک ترین لحظه ، هنگامی که در پاییز 1941م. (1320ش.) آلمانها به مسکو نزدیک شدند، مسکو را ترک نکرد. درسالهای پس از جنگ، سخنرانی چرچیل ، پایه و اساس \"جنگ سرد\" بین غرب و شرق را ایجاد کرد. اتحاد جماهیر شوروی* به این به خوبی پاسخ داد و در عرض چند سال، نه تنها اقتصاد ملی نابود شده توسط جنگ را بازیابی کرد، بلکه پایه های موشک هسته ای را نیز پایه گذاری کرد، که در دهه آینده دستیابی به اهداف نظامی را ممکن ساخت. استالین در 5 مارس 1953 (1332ش.) درگذشت. متن کامل گزارش پس از مرگ نیز از طریق رادیو پخش شد تا نشان دهد ، علیرغم \"ماهیت برگشت ناپذیر بیماری\" ، هرگونه اقدام ممکن انجام شده است. (در مورد مرگ استالین هنوز شک و شبهه هایی وجود دارد و برخی مرگ اورا طبیعی نمی دانند و معتقدند که اتحاد چهارنفره مالنکف، بریا، خروشچف و بولگانین او را به قتل رسانده اند). ابتدا جسد مومیایی شدهی وی را درکنار لنین به خاک سپرده بودند اما بلافاصله بعد از پایان کنگره بیست و دوم حزب کمونیست شوروی، یعنی روز اول نوامبر 1961 (1340ش.)، جسد مومیائی شده ی استالین را از مقبره لنین بیرون کشیدند و در گوشه ای در پای دیوار کرملین دفن کردند و مقبره لنین هم که آرامگاه لنین-استالین نام گذاری شده بود دوباره به همان نام سابق یعنی آرامگاه لنین خوانده شد. مجسمه های استالین را هم از مسکو و شهرهای دیگر برداشتند و اسامی شهرها و موسساتی که به نام استالین خوانده می شد تغییر یافت.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(148, 68, '71. Тильзи́тский мирный договор', NULL, '1807', '1186', '', NULL, 'پیمان تیلسیت\r\n\r\nمعاهدهای است که بین الکساندر اول* و ناپلئون در سال 1807 م. (1186ش.) بسته شد. طبق این معاهده فرانسه و روسیه متعهد شدند که از یکدیگر در برابر کشور سوم حمایت کنند و با بسته شدن این پیمان عملا فرانسه معاهدهی فین کن اشتاین را که طبق آن متعهد به حمایت نظامی از ایران بود و کمتر از سه ماه قبل از آن تاریخ امضا شده بود زیر پا گذاشت.\r\n\r\n72. Туркманча́йский ми́рный догово́р', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(149, 69, '', NULL, '1828', '1206', 'عهدنامه ترکمانچای', NULL, 'یکی از مهم ترین عهدنامه های دولت ایران و روسیه که در تاریخ 21 فوریه 1828 (2 اسفند 1206) امضا شد و به دومین جنگ ایران روسیه (1826-1828م.) پایان داد. نمایندگان ایران برای امضای این عهدنامه میرزا ابوالحسن خان شیرازی و اللهیارخان آصفالدوله و از سوی امپراتور روسیه ایوان پاسکویچ بودند. طبق این قرارداد سه ایالت ایروان، نخجوان و بخشهای دیگری از تالش به تصرف روسها درآمد و حاکمیت ایران بر دریای خزر محدودترشد و ایران به ناچار کاپیتولاسیون را پذیرفت.\r\n\r\nمفاد عهدنامه\r\n\r\nدولت ایران علاوه بر مناطقی که طی عهدنامه گلستان به روسیه واگذار کرده بود مناطق ایروان، نخجوان، اردوباد و بخشی از دشت مغان را به روسیه واگذار کرد و از قله آرارات تا نهر آستارا به عنوان منطقه مرزی مشخص شد.\r\n\r\nدولت روسیه اجازه یافت در هر نقطه ایران که صلاح بداند کنسول و تاجر بفرستند و همچنین تعرفه کالاهای وارداتی روسی به ایران تنها 5 درصد تعیین شد؛\r\n\r\nآزادی عبور و مرور کشتی های تجاری روس و دادن حق انحصاری به کشتی های جنگی روسیه برای تردد در دریاچه خزر، همچنین ایران از کشتی رانی در این دریاچه محروم شد؛\r\n\r\nپرداخت ده کرور (5 میلیون تومان) به صورت اقساطی از سوی ایران به روسیه به عنوان غرامت جنگی؛\r\n\r\nحمایت روسیه از ولیعهدی عباس میرزا؛\r\n\r\nمبادله اسرای دو طرف در عرض 4 ماه (این بند اندکی بعد از ترکمنچای دردسر ساز شد) ؛\r\n\r\nاعطای حق قضاوت کنسولی یا کاپیتالاسیون؛\r\n\r\nهمچنین تمامی خوانین آذربایجان که بر ضد دولت ایران شورش کرده بودند عفو شدند.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(150, 70, '73. Хрущёв Ники́та Серге́евич', NULL, '1894-1971', NULL, '', NULL, '[1971-1894] نیکیتا سرگیویچ خروشچف\r\n\r\nنیکیتا سرگیویچ خروشچف سیاستمدار مشهورشوروی است که دوران رهبری او را دوران \" ذوب یخها\" نامیده اند. وی در سال 1918م. (1297 ش.) به بلشویکها* پیوست و در جنگ داخلی شرکت کرد. پس از 2 سال از مدرسه حزب کمونیست فارغ التحصیل شد و در رویدادهای نظامی درگرجستان شرکت داشت. او در 7 سپتامبر 1953 (1332ش.) به عنوان دبیر اول کمیته مرکزی حزب بلشویک* انتخاب شد و در سال 1956م. (1335ش.) پس از تشکیل بیستمین کنگرهی حزب کمونیست رسما حکومت خود را بر شوروی آغاز کرد. او در آغاز گزارشی از حکومت استالین* و جنایاتش ارائه داد، درحالیکه از ارائه گزارش فعالیتهایی که خود در آن دست داشت، خودداری کرد. خروشچف* 14 سال در دستگاه حکومتی استالین فعالیت کرده بود و طبق نظرمفسران قطعا بسیار متملق بوده است که توانسته است از سوءظن استالین* در امان بماند. پس از مرگ استالین گروه 4 نفرهی مالنکف، بریا، خروشچف و بولگانین که در روزهای آخر در کنار استالین بودند (و براساس برخی از منابع تاریخی در توطئهی قتل وی نیز مشارکت داشتند) به تقسیم وظایف پرداختند و مالنکف سمت دبیراولی حزب کمونیست را برعهده گرفت و دیگران نیز وزارتخانهها را در دست گرفتند، در این میان خروشچف بود که عهدهدار هیچ مسئولیتی نشد و پس از مدت کوتاهی که مالنکف از سمت دبیر اولی استعفا داد، ابتدا به صورت موقت در جای وی نشست و سپس در کنگرهی بیستم رسما به این سمت برگزیده شد. زمان حکومت خروشچف با موفقیتهای علمی و صنعتی بسیاری برای شوروی همراه بود. در سال 1957م. (1336ش.) شوروی نخستین موشکهای قاره پیمای خود را با موفقیت آزمایش کرد و\r\n\r\nدر ماه اکتبر همین سال نخستین قمر مصنوعی شوروی به نام «اسپوتنیک» با یکی از همین موشکهای نیرومند به فضا پرتاب گردید. وی در 27مارس 1958 (1338ش.) به عنوان رئیس شورای وزیران اتحاد جماهیر شوروی منصوب شد. او بازیگر برجسته ای در صحنه سیاست خارجی بود و چندین بار توانست ابتکار عمل برای خلع سلاح همزمان با ایالات متحده و پایان آزمایشهای تسلیحات هسته ای را به دست بگیرد. در سال 1955م. (1334 ش.) وی در ژنو و با آیزنهاور ملاقات کرد. از 15 تا 27 سپتامبر ، وی از ایالات متحده دیدن، و در مجمع عمومی سازمان ملل سخنرانی کرد. سخنرانی روشن و احساسی او در تاریخ جهان ثبت شد. در 4 ژوئن 1961 (1340 ش.) ، خروشچف با جان اف کندی ملاقات کرد. این اولین و تنها دیدار دو رهبر بود. در دوران حکومت خروشچف به شدت به سمت حمایت از مصرف کننده متمایل شد و به واسطهی ناتوانی حکومت در تامین منابع مالی لازم جهت تحقق وعدهها و پرداخت بدهیهای خود، بیشتر شهروندان پس انداز خود را از دست دادند. از سال 1959م. (1338ش.) جهت تحقق وعدههای حکومت در راستای سه برابر کردن تولید گوشت، افرادی که در روستاها زندگی میکردند از نگهداری دام منع شدند و دولت احشام شخصی را خریداری کرد. اما در ادامه ناتوانی حکومت در دستیابی به این هدف، علی رغم فشار زیادی که به کشاورزان و دامداران وارد شده بود، به نارضایتی عمومی و امتناع از کار بر روی زمین های اشتراکی وکاهش 50 درصدی تولید غلات انجامید. تشکیل کنگرهی بیست و دوم حزب کمونیست شوروی در اواخر سال 1961م. (1340ش.) نقطهی اوج قدرت و موفقیت دوران حکومت خروشچف بر شوروی بشمار می آید، زیرا چندی پس از پایان کنگره دوران افول قدرت او آغاز میشود و این افول در طول سالهای 1962م. و 1963م. (1342-1341ش.) ادامه مییابد. طی این دوسال شوروی همچنان در مسابقهی تسخیر فضا و تولید موشکهای قارهپیما پیشتاز است، ولی از نظر داخلی شکست طرحهای توسعهی کشاورزی و ادامهی اختلافات مسلکی با چین، و از نظر سیاست خارجی، بحران روابط آمریکا و شوروی بر سرکوبا و عقب نشینی خروشچف، موقعیت او را روبه روز بیشتر تضعیف می کند. درنهایت با گزارش سوسولف درکنگرهی حزب خروشچف کنارگذاشته شده و برژنف به عنوان دبیراول حزب انتخاب میشود. پس از برکناری از قدرت خروشچف مدتی را در بازنشستگی زندگی کرد و در 11 سپتامبر 1971 (22 مهر 1343) درگذشت. وی در قبرستان ناوادویچیهی شهر مسکو به خاک سپرده شده است.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(151, 71, '74. Царе́вна', NULL, NULL, NULL, 'تزاردخت', NULL, 'اصطلاحی که برای خطاب دختر تزار استفاده می شود.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(152, 72, '75. Цари́ца', NULL, NULL, NULL, 'تزارینا', NULL, 'اصطلاحی که برای خطاب به تزارهای مونث و یا همسر تزار استفاده می شود', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(153, 73, '76. Царь', NULL, NULL, NULL, 'تزار', NULL, 'اصطلاح تزار برای خطاب به پادشاههای روسیه از زمان ایوان مخوف تا زمان پترکبیر مورد استفاده بوده است. از زمان پترکبیرکه عنوان امپراتوری برای روسیه در نظرگرفته شد،کلمهی امپراتور جایگزین تزار شد،گرچه در بین عامه مردم کلمهی تزار همچنان مورد استفاده قرار میگرفت. وجه تمایز تزار از مابقی سردمداران حکومت های فرد محور (شاه، سلطان، امیر و ...) جنبهی تا حدی مذهبی وی و نفی مطلق گرایی و تمایل به تنظیم دقیق قوانین و چارچوب های دولت بر اساس جهان بینی مردم است. این ایده برای درک یکی از اصول اصلی تمدن روسیه بسیار مهم است. خودکامگی همواره در سنت مردم روسیه مذموم بوده است. بر این اساس تزار در امور مردم جامعه و دهقانان تا زمانیکه به تهدید علیه حکومت تهدید نشوند دخالت نمیکند.\r\n\r\nСр. импера́тор, мона́рх, коро́ль', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03'),
(154, 74, '77. Цициа́нов, Па́вел Дмитре́евич', NULL, '1754-1806', NULL, '', NULL, '[1133-1184] پاول دمیتریویچ سیسیانُف\r\n\r\nژنرال پاول دمیتریویچ سیسیانف فرمانده گرجی تبار نیروهای پیاده نظام روسی است. او از سال 1786م. (1164ش.) به عنوان فرمانده در جنگ ترکیه و روسیه، در سال 1794م. (1174ش.) در قیام لهستان و در سال 1796 م. (1176ش.) در جنگ ایران و روسیه به عنوان دستیار ژنرال زوبُف شرکت داشت. وی در سال 1802 م. (1180ش.) به عنوان استاندار آستراخان انتخاب شد و در سال 1803م. (1181ش.) به دستور الکساندر اول *به منظور پس گرفتن قفقاز از ایران، روانهی این منطقه شد و این مساله باعث شعله ور شدن آتش جنگهای ده سالهی ایران و روسیه شد. او در سال 1804 م. (1182ش.) خانات گنجه و چند ایالت گرجستان را به روسیه اضافه کرد. در طول جنگهای ایران و روسیه (1804-1813م.) (1182- 1191 ش.)در سالهای 1804-1805م. (1182-1183ش.) حملات عباس میرزا* را دفع و چندین شکست را به ارتش ایران تحمیل کرد و خانات شکی و قرهباغ را به روسیه اضافه کرد. وی برای فتح مناطق مختلف قفقاز ابتدا کشتار فراوانی را به راه میانداخت و سپس با مذاکره و دادن رشوه به خانهای این مناطق آنها را به تسلیم شدن وگشودن درهای شهر ترغیب میکرد. در یکی از همین مذاکرات که به دعوت حسین قلی خان (برای پرداخت رشوه) ، خان باکوکه در آن زمان از توابع ایران بود، انجام شد، به قتل رسید. حسین قلی خان و اطرافیانش که از جنگها و خونریزیهای او ناراحت بودند، سیسیانوف را به این منطقه دعوت کرده و در فرصتی مناسب او و سربازانش را گلوله باران کردند و سر وی را برای فتحعلی شاه به تهران فرستادند.\r\n\r\nراهنمای فارسی معادلها به همراه ضبط دیگر آنها\r\n\r\nКак уже было сказано, адресаты этого словаря представляет собой некоторые группы в том числе, персоязычные историки и исследователи, которые не знают русский язык, при этом в указателе словаря существует словарные статьи по алфавитному порядку с их транскрипцией с персидскими алфавитами, что бы они могут использовать эти информации в своих исследованиях.', NULL, NULL, NULL, NULL, '2026-03-15 17:41:03');

-- --------------------------------------------------------

--
-- Table structure for table `historical_timeline_periods`
--

CREATE TABLE `historical_timeline_periods` (
  `id` int NOT NULL,
  `period` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `iran` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `russia` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `active` tinyint DEFAULT '0',
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `historical_timeline_periods`
--

INSERT INTO `historical_timeline_periods` (`id`, `period`, `iran`, `russia`, `active`, `sort_order`) VALUES
(1, '862–1584', 'Саманиды, Сельджуки', 'Рюриковичи', 0, 1),
(2, '1584–1721', 'Сефевиды', 'Рюриковичи, Романовы', 0, 2),
(3, '1721–1917', 'Афшариды, Зенды, Каджары', 'Романовы', 1, 3),
(4, '1917–1991', 'Пехлеви, Исламская Республика', 'СССР', 0, 4);

-- --------------------------------------------------------

--
-- Table structure for table `interactive_dictionaries`
--

CREATE TABLE `interactive_dictionaries` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `interactive_dictionaries`
--

INSERT INTO `interactive_dictionaries` (`id`, `name`, `image`) VALUES
(1, 'Мебель', 'mebel.jpg'),
(2, 'Бытовая техника', 'bitovTekhnika.jpg'),
(3, 'Электроника', '66f238de823c9701be5428651ec9bdcc.jpg'),
(4, 'Образование', '4ee644c310d4657e89b29826b965377d_original.62414.jpg'),
(5, 'Канцтовары', 'L_height.webp'),
(6, 'Офисные принадлежности', '20210726_01.jpg'),
(7, 'Ремесло', '291fa4c8dcba51c8198b2f81a748d67a.jpg'),
(8, 'Искусство', 'Алжирские_женщины._Версия_О.jpg'),
(9, 'Подарки', 'visual-image-placeholder.jpg'),
(10, 'Гигиена', 'visual-image-placeholder.jpg'),
(11, 'Освещение', 'visual-image-placeholder.jpg'),
(12, 'Декор', 'visual-image-placeholder.jpg'),
(32, 'Профессии', '1747342908927.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `interactive_words`
--

CREATE TABLE `interactive_words` (
  `id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `translate` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `dictionary_id` int NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `tags` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `interactive_words`
--

INSERT INTO `interactive_words` (`id`, `title`, `translate`, `dictionary_id`, `image`, `tags`) VALUES
(40, 'Стол', 'میز', 1, '/img/sample.png', 'furniture, wooden, home'),
(41, 'Стул', 'صندلی', 1, '/img/sample.png', 'furniture, comfortable, seating'),
(42, 'Диван', 'مبل', 1, '/img/sample.png', 'furniture, living room, comfort'),
(43, 'Кресло', 'صندلی راحتی', 1, '/img/sample.png', 'furniture, lounge, rest'),
(44, 'Кровать', 'تخت', 1, '/img/sample.png', 'furniture, bedroom, sleep'),
(45, 'Тумбочка', 'میز کناری', 1, '/img/sample.png', 'furniture, bedside, storage'),
(46, 'Шкаф', 'کمد', 1, '/img/sample.png', 'furniture, storage, organization'),
(47, 'Комод', 'کمد کشویی', 1, '/img/sample.png', 'furniture, drawers, storage'),
(48, 'Столик', 'میز کوچک', 1, '/img/sample.png', 'furniture, small, accent'),
(49, 'Полка', 'قفسه', 1, '/img/sample.png', 'furniture, storage, display'),
(50, 'Зеркало', 'آینه', 1, '/img/sample.png', 'furniture, reflection, decor'),
(51, 'Ковёр', 'فرش', 1, '/img/sample.png', 'furniture, floor, decoration'),
(52, 'Светильник', 'چراغ', 1, '/img/sample.png', 'furniture, lighting, home'),
(53, 'Рабочий стол', 'میز کار', 1, '/img/sample.png', 'furniture, office, productivity'),
(54, 'Вешалка', 'چوب لباسی', 1, '/img/sample.png', 'furniture, organization, storage'),
(55, 'Барный стул', 'صندلی بار', 1, '/img/sample.png', 'furniture, bar, seating'),
(56, 'Холодильник', 'یخچال', 2, '/img/3-1.webp', 'appliances, kitchen, cold'),
(57, 'Микроволновка', 'مایکروویو', 2, '/img/image_532g0z_InvVbH.png', 'appliances, kitchen, cooking'),
(58, 'Кофемашина', 'دستگاه قهوه', 2, '/img/images1111.jpg', 'appliances, coffee, brewing'),
(59, 'Чайник', 'کتری', 2, '/img/6b09771cfed0b097eed9b222692ab6f8.webp', 'appliances, kitchen, hot'),
(60, 'Плита', 'اجاق', 2, '/img/a3d9c0ba42e637283e46449692dbdcda_wi1000_tyout_wa_i_water.png__files_flib_1915.png', 'appliances, cooking, heat'),
(61, 'Стиральная машина', 'ماشین لباسشویی', 2, '/img/2_big.jpg', 'appliances, laundry, cleaning'),
(62, 'Посудомоечная машина', 'ماشین ظرفشویی', 2, '/img/posudomoechnaya_mashina_krona_kamaya_45_bi_3.jpg', 'appliances, kitchen, cleaning'),
(63, 'Вытяжка', 'هود', 2, '/img/3867.970.jpg', 'appliances, kitchen, ventilation'),
(64, 'Электрочайник', 'چای‌ساز', 2, '/img/elektrochaynik_kitchenaid_artisan_5kek1522eer_0.jpg', 'appliances, kitchen, boiling'),
(65, 'Блендер', 'مخلوط‌کن', 2, '/img/blender-inox-500w.jpg', 'appliances, kitchen, blending'),
(66, 'Тостер', 'توستر', 2, '/img/e19ff080_10e7_11ee_a052_9440c9a6d57d_ff5c4bc4_c1c3_11ee_a066_9440c9a6d57d.jpg', 'appliances, kitchen, breakfast'),
(67, 'Мясорубка', 'چرخ گوشت', 2, '/img/dd4m3trixaattxg9kzm87gnxac9qyate.jpg', 'appliances, kitchen, grinding'),
(68, 'Фритюрница', 'سرخ‌کن', 2, '/img/5748679466_w600_h600_5748679466.webp', 'appliances, kitchen, frying'),
(69, 'Кухонный комбайн', 'غذاساز', 2, '/img/MF_433CH-PRO-1-95.png', 'appliances, kitchen, multi-purpose'),
(70, 'Газовая плита', 'اجاق گاز', 2, '/img/50001-auto_width_1000.png', 'appliances, kitchen, cooking'),
(71, 'Кухонные весы', 'ترازوی آشپزخانه', 2, '/img/2058161224_kuhonnye-vesy-beurer.jpg', 'appliances, kitchen, measuring'),
(72, 'Смартфон', 'اسمارت‌فون', 3, '/img/sample.png', 'technology, mobile, communication'),
(73, 'Ноутбук', 'لپ‌تاپ', 3, '/img/sample.png', 'technology, portable, computing'),
(74, 'Телевизор', 'تلویزیون', 3, '/img/sample.png', 'entertainment, media, screen'),
(75, 'Планшет', 'تبلت', 3, '/img/sample.png', 'technology, devices, portable'),
(76, 'Камера', 'دوربین', 3, '/img/sample.png', 'photography, technology, capturing'),
(77, 'Наушники', 'هدفون', 3, '/img/sample.png', 'audio, technology, music'),
(78, 'Колонки', 'بلندگوها', 3, '/img/sample.png', 'audio, entertainment, sound'),
(79, 'Игровая консоль', 'کنسول بازی', 3, '/img/sample.png', 'entertainment, gaming, fun'),
(80, 'Модем', 'مودم', 3, '/img/sample.png', 'internet, technology, connectivity'),
(81, 'Роутер', 'روتر', 3, '/img/sample.png', 'internet, technology, network'),
(82, 'Умные часы', 'ساعت هوشمند', 3, '/img/sample.png', 'wearable, technology, fitness'),
(83, 'Флешка', 'فلش', 3, '/img/sample.png', 'storage, technology, data'),
(84, 'Монитор', 'مانیتور', 3, '/img/sample.png', 'technology, display, computing'),
(85, 'Принтер', 'پرینتر', 3, '/img/sample.png', 'technology, printing, office'),
(86, 'Сканер', 'اسکنر', 3, '/img/sample.png', 'technology, scanning, documents'),
(87, 'Беспроводные зарядки', 'شارژر بی‌سیم', 3, '/img/sample.png', 'technology, charging, convenience'),
(88, 'Книга', 'کتاب', 4, '/img/sample.png', 'reading, knowledge, literature'),
(89, 'Учебник', 'کتاب درسی', 4, '/img/sample.png', 'education, study, learning'),
(90, 'Тетрадь', 'دفتر', 4, '/img/sample.png', 'writing, notes, education'),
(91, 'Пенал', 'مداددان', 4, '/img/sample.png', 'stationery, organization, school'),
(92, 'Линейка', 'خط کش', 4, '/img/sample.png', 'measurement, education, tools'),
(93, 'Циркуль', 'پرگار', 4, '/img/sample.png', 'drawing, education, tools'),
(94, 'Маркер', 'ماژیک', 4, '/img/sample.png', 'writing, art, education'),
(95, 'Краски', 'رنگ‌ها', 4, '/img/sample.png', 'art, creativity, education'),
(96, 'Фломастер', 'فلومتر', 4, '/img/sample.png', 'writing, art, education'),
(97, 'Картон', 'کارتن', 4, '/img/sample.png', 'craft, education, materials'),
(98, 'Скетчбук', 'کتاب طراحی', 4, '/img/sample.png', 'art, sketching, creativity'),
(99, 'Глобус', 'کره زمین', 4, '/img/sample.png', 'geography, education, learning'),
(100, 'Словарь', 'فرهنگ لغت', 4, '/img/sample.png', 'language, education, reference'),
(101, 'Энциклопедия', 'دانشنامه', 4, '/img/sample.png', 'knowledge, reference, education'),
(102, 'Таблица умножения', 'جدول ضرب', 4, '/img/sample.png', 'math, education, learning'),
(103, 'Плакат', 'پوستر', 4, '/img/sample.png', 'education, information, display'),
(104, 'Блокнот', 'دفترچه', 5, '/img/sample.png', 'writing, notes, stationery'),
(105, 'Ручка', 'قلم', 5, '/img/sample.png', 'writing, tools, stationery'),
(106, 'Ластик', 'پاک‌کن', 5, '/img/sample.png', 'writing, correction, tools'),
(107, 'Папка', 'پوشه', 5, '/img/sample.png', 'office, organization, supplies'),
(108, 'Стикеры', 'برچسب‌ها', 5, '/img/sample.png', 'notes, reminders, stationery'),
(109, 'Клей', 'چسب', 5, '/img/sample.png', 'craft, education, supplies'),
(110, 'Ножницы', 'قیچی', 5, '/img/sample.png', 'cutting, tools, stationery'),
(111, 'Линейка', 'خط‌کش', 5, '/img/sample.png', 'measurement, tools, stationery'),
(112, 'Циркуль', 'پرگار', 5, '/img/sample.png', 'drawing, tools, stationery'),
(113, 'Картридж', 'کارتریج', 6, '/img/sample.png', 'printing, supplies, office'),
(114, 'Маркеры', 'ماژیک‌ها', 5, '/img/sample.png', 'drawing, art, stationery'),
(115, 'Карандаш', 'مداد', 5, '/img/sample.png', 'writing, drawing, tools'),
(116, 'Папка для документов', 'پوشه مدارک', 5, '/img/sample.png', 'organization, office, supplies'),
(117, 'Скрепка', 'گیره', 5, '/img/sample.png', 'stationery, organization, office'),
(118, 'Бумага для заметок', 'کاغذ یادداشت', 5, '/img/sample.png', 'writing, notes, stationery'),
(119, 'Пенал', 'مداددان', 5, '/img/sample.png', 'stationery, organization, school'),
(120, 'Картридж', 'کارتریج', 6, '/img/sample.png', 'printing, supplies, office'),
(121, 'Принтер', 'پرینتر', 6, '/img/sample.png', 'printing, technology, office'),
(122, 'Календарь', 'تقویم', 6, '/img/sample.png', 'planning, time, organization'),
(123, 'Стикер', 'برچسب', 5, '/img/sample.png', 'notes, reminders, stationery'),
(124, 'Линейка', 'خط‌کش', 5, '/img/sample.png', 'measurement, tools, stationery'),
(125, 'Циркуль', 'پرگار', 5, '/img/sample.png', 'drawing, tools, stationery'),
(126, 'Брошюра', 'کتابچه', 6, '/img/sample.png', 'printing, information, office'),
(127, 'Картон', 'کارتن', 7, '/img/sample.png', 'craft, supplies, materials'),
(128, 'Файлы', 'فایل‌ها', 6, '/img/sample.png', 'organization, office, supplies'),
(129, 'Доска для заметок', 'تابلوی یادداشت', 6, '/img/sample.png', 'organization, office, planning'),
(130, 'Папка для бумаг', 'پوشه کاغذ', 6, '/img/sample.png', 'office, organization, supplies'),
(131, 'Степлер', 'منگنه', 6, '/img/sample.png', 'office, binding, supplies'),
(132, 'Клей-карандаш', 'چسب مدادی', 6, '/img/sample.png', 'stationery, adhesive, office'),
(133, 'Лоток для бумаг', 'جای کاغذ', 6, '/img/sample.png', 'organization, office, supplies'),
(134, 'Картонные папки', 'پوشه‌های مقوایی', 6, '/img/sample.png', 'organization, office, supplies'),
(135, 'Блокнот для записей', 'دفترچه یادداشت', 6, '/img/sample.png', 'writing, notes, stationery'),
(136, 'Картон', 'کارتن', 7, '/img/sample.png', 'craft, supplies, materials'),
(137, 'Краски', 'رنگ‌ها', 7, '/img/sample.png', 'art, creativity, craft'),
(138, 'Шаблоны', 'الگوها', 7, '/img/sample.png', 'craft, design, templates'),
(139, 'Нитки', 'نخ‌ها', 7, '/img/sample.png', 'craft, sewing, materials'),
(140, 'Кусачки', 'کاتر', 7, '/img/sample.png', 'craft, tools, cutting'),
(141, 'Клей', 'چسب', 7, '/img/sample.png', 'craft, adhesive, supplies'),
(142, 'Ленты', 'نوارها', 7, '/img/sample.png', 'craft, decoration, materials'),
(143, 'Бусины', 'مرواریدها', 7, '/img/sample.png', 'craft, jewelry, materials'),
(144, 'Ткань', 'پارچه', 7, '/img/sample.png', 'craft, sewing, materials'),
(145, 'Картонные коробки', 'جعبه‌های مقوایی', 7, '/img/sample.png', 'craft, packaging, materials'),
(146, 'Наборы для творчества', 'مجموعه‌های خلاقیت', 7, '/img/sample.png', 'craft, creativity, kits'),
(147, 'Фломастеры', 'فلومترها', 7, '/img/sample.png', 'art, drawing, craft'),
(148, 'Декор для творчества', 'دکوری برای خلاقیت', 7, '/img/sample.png', 'craft, decoration, supplies'),
(149, 'Модели', 'مدل‌ها', 7, '/img/sample.png', 'craft, building, materials'),
(150, 'Картонные шаблоны', 'الگوهای مقوایی', 7, '/img/sample.png', 'craft, design, templates'),
(151, 'Трафареты', 'شابلون‌ها', 7, '/img/sample.png', 'craft, design, templates'),
(152, 'Фотография', 'عکس', 8, '/img/sample.png', 'memories, images, photography'),
(153, 'Картина', 'تابلو', 8, '/img/sample.png', 'art, creativity, canvas'),
(154, 'Скульптура', 'مجسمه', 8, '/img/sample.png', 'art, three-dimensional, creativity'),
(155, 'Графика', 'گرافیک', 8, '/img/sample.png', 'art, design, creativity'),
(156, 'Иллюстрация', 'تصویر', 8, '/img/sample.png', 'art, drawing, creativity'),
(157, 'Масло', 'رنگ روغن', 8, '/img/sample.png', 'art, painting, creativity'),
(158, 'Акварель', 'آبرنگ', 8, '/img/sample.png', 'art, painting, creativity'),
(159, 'Карандаш', 'مداد', 8, '/img/sample.png', 'art, drawing, creativity'),
(160, 'Краски', 'رنگ‌ها', 8, '/img/sample.png', 'art, painting, creativity'),
(161, 'Бумага для рисования', 'کاغذ طراحی', 8, '/img/sample.png', 'art, drawing, creativity'),
(162, 'Палитра', 'پالت', 8, '/img/sample.png', 'art, painting, creativity'),
(163, 'Кисть', 'قلم مو', 8, '/img/sample.png', 'art, painting, creativity'),
(164, 'Эскиз', 'طرح', 8, '/img/sample.png', 'art, drawing, creativity'),
(165, 'Рисунок', 'نقاشی', 8, '/img/sample.png', 'art, creativity, design'),
(166, 'Творческий набор', 'مجموعه خلاقیت', 8, '/img/sample.png', 'art, creativity, supplies'),
(167, 'Выставка', 'نمایشگاه', 8, '/img/sample.png', 'art, events, creativity'),
(168, 'Открытка', 'کارت پستال', 9, '/img/sample.png', 'gifts, greetings, stationery'),
(169, 'Подарочная упаковка', 'بسته هدیه', 9, '/img/sample.png', 'gifts, packaging, celebration'),
(170, 'Игрушка', 'اسباب‌بازی', 9, '/img/sample.png', 'gifts, fun, children'),
(171, 'Косметика', 'آرایشی', 9, '/img/sample.png', 'gifts, beauty, self-care'),
(172, 'Книга', 'کتاب', 9, '/img/sample.png', 'gifts, reading, knowledge'),
(173, 'Часы', 'ساعت', 9, '/img/sample.png', 'gifts, accessories, time'),
(174, 'Ювелирные изделия', 'جواهرات', 9, '/img/sample.png', 'gifts, jewelry, beauty'),
(175, 'Сладости', 'شیرینی', 9, '/img/sample.png', 'gifts, food, treats'),
(176, 'Аксессуары', 'لوازم جانبی', 9, '/img/sample.png', 'gifts, fashion, style'),
(177, 'Картина', 'تابلو', 9, '/img/sample.png', 'gifts, art, decoration'),
(178, 'Фоторамка', 'قاب عکس', 9, '/img/sample.png', 'gifts, memories, decoration'),
(179, 'Шарф', 'شال', 9, '/img/sample.png', 'gifts, clothing, warmth'),
(180, 'Кружка', 'لیوان', 9, '/img/sample.png', 'gifts, kitchen, drinkware'),
(181, 'Брелок', 'کلیدساز', 9, '/img/sample.png', 'gifts, accessories, personal'),
(182, 'Набор для творчества', 'مجموعه خلاقیت', 9, '/img/sample.png', 'gifts, creativity, fun'),
(183, 'Подарочный сертификат', 'گواهی هدیه', 9, '/img/sample.png', 'gifts, experience, choice'),
(184, 'Дезодорант', 'دئودورانت', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(185, 'Гель для душа', 'ژل دوش', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(186, 'Лосьон', 'لوسیون', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(187, 'Крем', 'کرم', 10, '/img/sample.png', 'cleaning, hygiene, beauty'),
(188, 'Салфетки', 'دستمال', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(189, 'Маска для лица', 'ماسک صورت', 10, '/img/sample.png', 'cleaning, hygiene, beauty'),
(190, 'Туалетный гель', 'ژل توالت', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(191, 'Зубная паста', 'خمیردندان', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(192, 'Шампунь для волос', 'شامپو مو', 10, '/img/sample.png', 'cleaning, hygiene, beauty'),
(193, 'Мыло для рук', 'صابون دست', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(194, 'Спрей для уборки', 'اسپری تمیزکننده', 10, '/img/sample.png', 'cleaning, hygiene, home'),
(195, 'Антисептик', 'ضد عفونی کننده', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(196, 'Косметические ватные диски', 'پدهای آرایشی', 10, '/img/sample.png', 'cleaning, hygiene, beauty'),
(197, 'Солнцезащитный крем', 'کرم ضد آفتاب', 10, '/img/sample.png', 'cleaning, hygiene, beauty'),
(198, 'Масло для тела', 'روغن بدن', 10, '/img/sample.png', 'cleaning, hygiene, beauty'),
(199, 'Детское мыло', 'صابون کودک', 10, '/img/sample.png', 'cleaning, hygiene, personal care'),
(200, 'Настольная лампа', 'لامپ رومیزی', 11, '/img/sample.png', 'lighting, home, decor'),
(201, 'Люстра', 'لوستر', 11, '/img/sample.png', 'lighting, home, decor'),
(202, 'Настенные светильники', 'چراغ‌های دیواری', 11, '/img/sample.png', 'lighting, home, decor'),
(203, 'Светодиодные лампы', 'لامپ‌های LED', 11, '/img/sample.png', 'lighting, technology, energy'),
(204, 'Торшер', 'چراغ ایستاده', 11, '/img/sample.png', 'lighting, home, decor'),
(205, 'Светильники для кухни', 'چراغ‌های آشپزخانه', 11, '/img/sample.png', 'lighting, home, kitchen'),
(206, 'Светильники для ванной', 'چراغ‌های حمام', 11, '/img/sample.png', 'lighting, home, bathroom'),
(207, 'Фонари', 'چراغ قوه', 11, '/img/sample.png', 'lighting, outdoor, portable'),
(208, 'Светильники для сада', 'چراغ‌های باغ', 11, '/img/sample.png', 'lighting, outdoor, decor'),
(209, 'Гирлянды', 'چراغ‌های تزئینی', 11, '/img/sample.png', 'lighting, decoration, festive'),
(210, 'Светильники на солнечных батареях', 'چراغ‌های خورشیدی', 11, '/img/sample.png', 'lighting, outdoor, energy'),
(211, 'Светильники с датчиком движения', 'چراغ‌های حسگر', 11, '/img/sample.png', 'lighting, safety, automatic'),
(212, 'Декоративные свечи', 'شمع‌های تزئینی', 11, '/img/sample.png', 'lighting, decor, ambiance'),
(213, 'Лампы с регулировкой яркости', 'لامپ‌های قابل تنظیم', 11, '/img/sample.png', 'lighting, home, convenience'),
(214, 'Светильники для рабочего стола', 'چراغ‌های میز کار', 11, '/img/sample.png', 'lighting, office, productivity'),
(215, 'Светильники для аквариума', 'چراغ‌های آکواریوم', 11, '/img/sample.png', 'lighting, aquarium, decor'),
(216, 'Картина', 'تابلو', 12, '/img/sample.png', 'decor, art, home'),
(217, 'Ваза', 'گلدان', 12, '/img/sample.png', 'decor, flowers, home'),
(218, 'Скульптура', 'مجسمه', 12, '/img/sample.png', 'decor, art, home'),
(219, 'Коврик', 'فرش', 12, '/img/sample.png', 'decor, floor, home'),
(220, 'Зеркало', 'آینه', 12, '/img/sample.png', 'decor, reflection, home'),
(221, 'Шторы', 'پرده‌ها', 12, '/img/sample.png', 'decor, window, home'),
(222, 'Декоративные подушки', 'بالش‌های تزئینی', 12, '/img/sample.png', 'decor, comfort, home'),
(223, 'Настенные часы', 'ساعت دیواری', 12, '/img/sample.png', 'decor, time, home'),
(224, 'Фоторамка', 'قاب عکس', 12, '/img/sample.png', 'decor, memories, home'),
(225, 'Композиции из сухих цветов', 'ترکیب گل‌های خشک', 12, '/img/sample.png', 'decor, flowers, home'),
(226, 'Светильники', 'چراغ‌ها', 12, '/img/sample.png', 'decor, lighting, home'),
(227, 'Декоративные элементы', 'عناصر تزئینی', 12, '/img/sample.png', 'decor, design, home'),
(228, 'Статуэтки', 'مجسمه‌های کوچک', 12, '/img/sample.png', 'decor, art, home'),
(229, 'Постеры', 'پوسترها', 12, '/img/sample.png', 'decor, art, home'),
(230, 'Бра', 'چراغ دیواری', 12, '/img/sample.png', 'decor, lighting, home'),
(231, 'Книги для декора', 'کتاب‌های تزئینی', 12, '/img/sample.png', 'decor, literature, home');

-- --------------------------------------------------------

--
-- Table structure for table `likes`
--

CREATE TABLE `likes` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `visual_word_id` int DEFAULT NULL,
  `interactive_dictionary_id` int DEFAULT NULL,
  `interactive_word_id` int DEFAULT NULL,
  `clickable_dictionary_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `likes`
--

INSERT INTO `likes` (`id`, `user_id`, `visual_word_id`, `interactive_dictionary_id`, `interactive_word_id`, `clickable_dictionary_id`) VALUES
(7, 2, 7, NULL, NULL, NULL),
(8, 2, 21, NULL, NULL, NULL),
(9, 2, 41, NULL, NULL, NULL),
(10, 2, 28, NULL, NULL, NULL),
(16, 2, 38, NULL, NULL, NULL),
(17, 2, 10, NULL, NULL, NULL),
(18, 2, 50, NULL, NULL, NULL),
(19, 2, 42, NULL, NULL, NULL),
(51, 2, NULL, NULL, 58, NULL),
(52, 2, NULL, NULL, 69, NULL),
(53, 2, NULL, NULL, 71, NULL),
(54, 2, NULL, NULL, 70, NULL),
(55, 2, NULL, NULL, 60, NULL),
(56, 2, NULL, NULL, 62, NULL),
(57, 2, NULL, NULL, 57, NULL),
(58, 2, NULL, NULL, 65, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `normalwords`
--

CREATE TABLE `normalwords` (
  `id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `translate` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `dictionary` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `category` int NOT NULL,
  `examples` text COLLATE utf8mb4_general_ci,
  `image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `video` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tags` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `normalwords`
--

INSERT INTO `normalwords` (`id`, `title`, `translate`, `description`, `dictionary`, `category`, `examples`, `image`, `video`, `tags`) VALUES
(5, 'Огурец', 'خیار', 'Свежий и хрустящий овощ, часто используется в салатах.', NULL, 1, 'Можно нарезать в салаты.\nИспользуется в закусках.\nХорошо сочетается с уксусом.', '/img/ogurci-350x350.png', '/video/sample.mp4', 'fresh, green, salad'),
(6, 'Помидор', 'گوجه فرنگی', 'Сочный красный овощ, основной ингредиент для многих блюд.', NULL, 1, 'Добавляется в салаты.\nИспользуется для приготовления соусов.\nХорошо подходит для бутербродов.', '/img/420-1.png', '/video/sample.mp4', 'red, juicy, vegetable'),
(7, 'Яблоко', 'سیب', 'Сладкий фрукт, который богат витаминами.', NULL, 2, 'Употребляется в свежем виде.\nХорошо подходит для выпечки.\nМожно делать соки и пюре.', '/img/sample.png', '/video/sample.mp4', 'fruit, sweet, crunchy'),
(8, 'Груша', 'گلابی', 'Сладкий и мягкий фрукт, часто используется в десертах.', NULL, 2, 'Можно добавлять в салаты.\nИдеально подходит для запеканок.\nСлужит основой для сладких соусов.', '/img/sample.png', '/video/sample.mp4', 'sweet, soft, fruit'),
(9, 'Морковь', 'هویج', 'Овощ, богатый витаминами и полезными веществами.', NULL, 1, 'Часто используется в супах.\nХорошо подходит для салатов.\nСладкая и питательная закуска.', '/img/Канада.jpg', '/video/sample.mp4', 'orange, root, healthy'),
(10, 'Банан', 'موز', 'Сладкий тропический фрукт, идеален для перекусов.', NULL, 2, 'Можно есть в сыром виде.\nИспользуется в смузи.\nХорошо подходит для выпечки.', '/img/sample.png', '/video/sample.mp4', 'yellow, fruit, tropical'),
(11, 'Картофель', 'سیب زمینی', 'Основной продукт питания, используется во многих блюдах.', NULL, 1, 'Можно жарить, варить или запекать.\nИдеален для гарниров.\nХорошо сочетается с мясом.', '/img/51d261ac056a5810d470907d606c.webp', '/video/sample.mp4', 'starchy, versatile, vegetable'),
(12, 'Лук', 'پیاز', 'Овощ с ярким вкусом и ароматом, часто используется в кулинарии.', NULL, 1, 'Добавляется в супы и соусы.\nИспользуется как основа для многих блюд.\nМожно есть в сыром виде.', '/img/sample.png', '/video/sample.mp4', 'bulb, pungent, aromatic'),
(13, 'Чеснок', 'سیر', 'Специя с сильным ароматом, придает блюдам особый вкус.', NULL, 1, 'Используется в соусах и маринадах.\nДобавляется в мясные блюда.\nМожно есть в сыром виде для здоровья.', '/img/sample.png', '/video/sample.mp4', 'spicy, flavor, seasoning'),
(14, 'Перец', 'فلفل', 'Овощ с острым вкусом, часто используется для придания остроты.', NULL, 1, 'Добавляется в салаты и мясные блюда.\nИспользуется в соусах.\nХорошо сочетается с рисом.', '/img/sample.png', '/video/sample.mp4', 'spicy, colorful, vegetable'),
(15, 'Малина', 'تمشک', 'Сладкий ягодный фрукт, который часто используется в десертах.', NULL, 2, 'Добавляется в йогурты.\nИспользуется для приготовления варенья.\nИдеален для смузи.', '/img/sample.png', '/video/sample.mp4', 'berry, sweet, red'),
(16, 'Клубника', 'توت فرنگی', 'Популярный фрукт, который часто едят в свежем виде.', NULL, 2, 'Добавляется в десерты.\nИспользуется для приготовления соков.\nИдеальна для украшения блюд.', '/img/sample.png', '/video/sample.mp4', 'sweet, dessert, fruit'),
(17, 'Киви', 'کیوی', 'Экзотический фрукт с ярким вкусом и цветом.', NULL, 2, 'Можно есть в сыром виде.\nИспользуется в салатах.\nДобавляется в смузи.', '/img/sample.png', '/video/sample.mp4', 'green, exotic, fruit'),
(18, 'Виноград', 'انگور', 'Сладкий и сочный фрукт, который бывает разных сортов.', NULL, 2, 'Можно есть в сыром виде.\nИспользуется для приготовления вина.\nИдеален для перекусов.', '/img/sample.png', '/video/sample.mp4', 'bunch, sweet, fruit'),
(19, 'Арбуз', 'هندوانه', 'Большой сочный фрукт, идеален для летнего времени.', NULL, 2, 'Можно есть в сыром виде.\nИспользуется для приготовления соков.\nХорошо утоляет жажду.', '/img/sample.png', '/video/sample.mp4', 'refreshing, summer, fruit'),
(20, 'Дыня', 'ملون', 'Сладкий фрукт, который часто едят в летнее время.', NULL, 2, 'Можно есть в сыром виде.\nДобавляется в фруктовые салаты.\nХорошо подходит для десертов.', '/img/sample.png', '/video/sample.mp4', 'sweet, ripe, fruit'),
(21, 'Персик', 'هلو', 'Сочный фрукт с мягкой мякотью.', NULL, 2, 'Можно есть в сыром виде.\nИспользуется для приготовления компотов.\nХорошо подходит для десертов.', '/img/sample.png', '/video/sample.mp4', 'juicy, soft, fruit'),
(22, 'Абрикос', 'زردآلو', 'Сладкий фрукт, который часто используется в вареньях.', NULL, 2, 'Можно есть в сыром виде.\nИспользуется для приготовления десертов.\nИдеален для смузи.', '/img/sample.png', '/video/sample.mp4', 'sweet, orange, fruit'),
(23, 'Брокколи', 'بروکلی', 'Полезный овощ, богатый витаминами и минералами.', NULL, 1, 'Можно варить или запекать.\nИспользуется в салатах.\nХорошо сочетается с чесноком.', '/img/sample.png', '/video/sample.mp4', 'green, healthy, vegetable'),
(24, 'Цуккини', 'کدو سبز', 'Овощ, который часто используется в итальянской кухне.', NULL, 1, 'Можно жарить или запекать.\nДобавляется в супы и рагу.\nХорошо подходит для гарниров.', '/img/sample.png', '/video/sample.mp4', 'vegetable, versatile, green'),
(25, 'Капуста', 'کلم', 'Овощ, который бывает разных сортов.', NULL, 1, 'Используется для приготовления салатов.\nДобавляется в супы и рагу.\nХорошо сохраняется в холодильнике.', '/img/sample.png', '/video/sample.mp4', 'leafy, green, vegetable'),
(26, 'Сельдерей', 'کرفس', 'Хрустящий овощ, который часто используется в салатах.', NULL, 1, 'Добавляется в супы и закуски.\nИспользуется в смузи.\nМожно есть в сыром виде.', '/img/sample.png', '/video/sample.mp4', 'crunchy, healthy, snack'),
(27, 'Спаржа', 'اسپاگتی', 'Полезный овощ, который часто используется в диетах.', NULL, 1, 'Можно варить или запекать.\nДобавляется в салаты.\nХорошо сочетается с лимоном.', '/img/sample.png', '/video/sample.mp4', 'tender, green, vegetable'),
(28, 'Томат', 'گوجه', 'Сочный овощ, основной ингредиент в салатах и соусах.', NULL, 1, 'Можно есть в сыром виде.\nИспользуется для приготовления соусов.\nХорошо сочетается с базиликом.', '/img/sample.png', '/video/sample.mp4', 'red, juicy, salad'),
(29, 'Фасоль', 'لوبیا', 'Бобовый овощ, богатый белком.', NULL, 1, 'Используется в супах и салатах.\nХорошо подходит для гарниров.\nМожно добавлять в рагу.', '/img/sample.png', '/video/sample.mp4', 'protein, legume, healthy'),
(30, 'Гречка', 'جودوسر', 'Зерновой продукт, используемый в различных блюдах.', NULL, 1, 'Можно варить или запекать.\nИспользуется в салатах.\nХорошо подходит для гарниров.', '/img/sample.png', '/video/sample.mp4', 'grain, healthy, nutritious'),
(31, 'Рис', 'برنج', 'Основной продукт питания, используемый во многих кухнях.', NULL, 1, 'Можно варить или жарить.\nИспользуется в салатах и гарнирах.\nХорошо сочетается с мясом.', '/img/sample.png', '/video/sample.mp4', 'staple, grain, versatile'),
(32, 'Пшеница', 'گندم', 'Основной злак, используемый для производства муки.', NULL, 1, 'Используется для приготовления хлеба.\nДобавляется в каши.\nХорошо подходит для гарниров.', '/img/sample.png', '/video/sample.mp4', 'grain, flour, staple'),
(33, 'Овсянка', 'جو دوسر', 'Полезный злак, часто используемый на завтрак.', NULL, 1, 'Можно варить или запекать.\nДобавляется в смузи.\nХорошо подходит для здоровья.', '/img/sample.png', '/video/sample.mp4', 'breakfast, healthy, grain'),
(34, 'Кукуруза', 'ذرت', 'Сладкий злак, используемый в различных блюдах.', NULL, 1, 'Можно варить или жарить.\nДобавляется в салаты и гарниры.\nХорошо подходит для закусок.', '/img/sample.png', '/video/sample.mp4', 'sweet, corn, vegetable'),
(35, 'Чай', 'چای', 'Популярный напиток, который можно подавать горячим или холодным.', NULL, 1, 'Способен утолить жажду.\nИспользуется в кулинарии.\nХорошо сочетается с медом.', '/img/sample.png', '/video/sample.mp4', 'beverage, hot, refreshing'),
(36, 'Кофе', 'قهوه', 'Популярный напиток, который обычно употребляется утром.', NULL, 1, 'Можно подавать горячим или холодным.\nИспользуется в десертах.\nХорошо сочетается с молоком.', '/img/sample.png', '/video/sample.mp4', 'beverage, energizing, dark'),
(37, 'Сахар', 'شکر', 'Сладкий продукт, используемый в кулинарии.', NULL, 1, 'Используется в выпечке и десертах.\nДобавляется в напитки.\nХорошо подходит для консервирования.', '/img/sample.png', '/video/sample.mp4', 'sweetener, white, granular'),
(38, 'Соль', 'نمک', 'Необходимый ингредиент, который усиливает вкус.', NULL, 1, 'Используется в кулинарии.\nДобавляется в консервированные продукты.\nХорошо подходит для приготовления мяса.', '/img/sample.png', '/video/sample.mp4', 'seasoning, white, mineral'),
(39, 'Перец черный', 'فلفل سیاه', 'Специя, придающая блюдам остроту.', NULL, 1, 'Используется в соусах и маринадах.\nДобавляется в мясные блюда.\nХорошо сочетается с овощами.', '/img/sample.png', '/video/sample.mp4', 'spicy, seasoning, black'),
(40, 'Перец красный', 'فلفل قرمز', 'Острая специя, используемая в кулинарии.', NULL, 1, 'Добавляется в салаты и закуски.\nИспользуется в соусах.\nХорошо сочетается с рисом.', '/img/sample.png', '/video/sample.mp4', 'spicy, seasoning, red'),
(41, 'Вода', 'آب', 'Основной компонент жизни, необходимый для организма.', NULL, 1, 'Используется для приготовления пищи.\nУтоляет жажду.\nХорошо подходит для приготовления напитков.', '/img/sample.png', '/video/sample.mp4', 'liquid, essential, drink'),
(42, 'Молоко', 'شیر', 'Дорожный напиток, богатый кальцием.', NULL, 1, 'Используется в кофе и чае.\nДобавляется в каши.\nХорошо подходит для выпечки.', '/img/sample.png', '/video/sample.mp4', 'dairy, drink, white'),
(43, 'Йогурт', 'ماست', 'Ферментированный молочный продукт, полезный для здоровья.', NULL, 1, 'Можно есть с фруктами.\nИспользуется в соусах.\nДобавляется в смузи.', '/img/sample.png', '/video/sample.mp4', 'dairy, snack, creamy'),
(44, 'Сметана', 'خامه ترش', 'Кисломолочный продукт, часто используется в кулинарии.', NULL, 1, 'Добавляется в борщ.\nИспользуется в салатах.\nХорошо подходит для выпечки.', '/img/sample.png', '/video/sample.mp4', 'dairy, topping, sour'),
(45, 'Творог', 'پنیر خامه‌ای', 'Нежирный молочный продукт, богатый белком.', NULL, 1, 'Можно есть с медом.\nИспользуется в запеканках.\nХорошо подходит для диет.', '/img/sample.png', '/video/sample.mp4', 'dairy, protein, soft'),
(46, 'Масло', 'کره', 'Жирный продукт, используемый в кулинарии.', NULL, 1, 'Используется для жарки и запекания.\nДобавляется в выпечку.\nХорошо подходит для приготовления соусов.', '/img/sample.png', '/video/sample.mp4', 'fat, cooking, creamy'),
(47, 'Спагетти', 'اسپاگتی', 'Популярное итальянское блюдо, состоящее из пасты.', NULL, 1, 'Можно подавать с соусами.\nИспользуется в салатах.\nХорошо сочетается с овощами.', '/img/sample.png', '/video/sample.mp4', 'pasta, Italian, dish'),
(48, 'Паста', 'پاستا', 'Универсальный продукт, используемый в различных кухнях.', NULL, 1, 'Можно подавать с соусами.\nИспользуется в салатах.\nХорошо подходит для гарниров.', '/img/sample.png', '/video/sample.mp4', 'carbohydrate, dish, versatile'),
(49, 'Суп', 'سوپ', 'Теплое блюдо, часто подается в качестве первой еды.', NULL, 1, 'Можно готовить на основе овощей или мяса.\nХорошо подходит для холодной погоды.\nДобавляются различные специи.', '/img/sample.png', '/video/sample.mp4', 'liquid, meal, warm'),
(50, 'Салат', 'سالاد', 'Блюдо, состоящее из свежих овощей и/или фруктов.', NULL, 1, 'Можно добавлять различные ингредиенты.\nИспользуется как гарнир или основное блюдо.\nХорошо подходит для лета.', '/img/sample.png', '/video/sample.mp4', 'fresh, healthy, mix'),
(54, 'Ананас1', 'آناناس', 'тест', NULL, 1, 'тест', '/img/1747370379521.jpg', NULL, 'тест');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `parent_id` int DEFAULT NULL,
  `comment` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `user_id`, `parent_id`, `comment`) VALUES
(15, 4, NULL, 'Shiny asking for food'),
(17, 4, 15, 'ans1'),
(18, 4, 15, 'ans2'),
(19, 4, 15, 'ans3'),
(20, 4, 17, 'reply to ans1'),
(21, 4, 20, 'reply to the reply of ans1'),
(22, 4, 18, 'ans2 reply'),
(23, 4, NULL, 'shiny second question'),
(24, 4, 17, 'reply to ans1 to 1'),
(57, 3, NULL, 'Shiny asking for food'),
(59, 3, 57, 'ans1'),
(60, 3, 57, 'ans2'),
(61, 3, 57, 'ans3'),
(62, 3, 59, 'reply to ans1'),
(63, 3, 62, 'reply to the reply of ans1'),
(64, 3, 60, 'ans2 reply'),
(65, 3, NULL, 'shiny second question'),
(66, 3, 59, 'reply to ans1 to 1');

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
  `liked` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` datetime NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
(3, 'Солдат после долгой службы возвращался домой. Он устал и хотел есть. В деревне он постучался в дом и попросил отдохнуть. Старуха пустила его, но сказала, что у неё нет -----. Однако в доме пахло пирогами. Тогда солдат предложил сварить кашу из -----. Он попросил котёл, налил в него воды и положил туда топор. Когда вода закипела, он сказал, что жаль, что нет -----, и старуха её принесла. Потом он добавил, что неплохо было бы положить немного масла. Старуха принесла и масло. Каша получилась вкусной. В конце старуха спросила, когда они будут есть топор, а солдат ответил, что он ещё не -----. Он положил его в рюкзак и ушёл. Так солдат получил вкусный ----- благодаря своей хитрости.', 'еды,топор,крупы,он не сварился,кашу', '[[\"денег\", \"еды\", \" времени\"], [\"камень\", \"нож\", \"топор\"], [\"крупы\", \"хлеба\", \"лука\"], [\"он потерян\", \"он не сварился\", \"он вкусный\"], [\"наказание\", \"кашу\", \"отдых\"]]', 3);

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
(11, 'Почему солдат постучался в дом старухи?', 'Он хотел переночевать.,Он устал и хотел поесть.,Он искал свою семью.', 'Он устал и хотел поесть.', 3),
(12, 'Кто был Мороз Иванович?', 'Лесной разбойник,Хозяин зимы и холода,Старик, потерявшийся в лесу,Волшебник из жарких стран', 'Хозяин зимы и холода', 2),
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
(1, 'ВЕСЁЛЫЙ ПИСАТЕЛЬ', 'Эдуáрд Успéнский – замечáтельный росси́йский дéтский писáтель. Сáмые популя́рные геро́и его́ книг— до́брый Крокоди́л Ге́на, Чебура́шка, кот Матро́скин и Дя́дя Фёдор.\r\nКни́га Успе́нского «Дя́дя Фёдор, пёс и кот» вы́шла в 1974 году́. Гла́вным геро́ем кни́ги был шестиле́тний ма́льчик, кото́рого зва́ли Дя́дей Фёдором. Обы́чно сло́во «дя́дя» испо́льзуют ма́ленькие де́ти, когда́ разгова́ривают со взро́слыми мужчи́нами. Ма́ма и па́па называ́ли своего́ сы́на дя́дей Фёдором, потому́ что он был о́чень у́мным и серьёзным.Одна́жды Дя́дя Фёдор нашёл кота́, кото́рого зва́ли Матро́скин. Кста́ти, кот прекра́сно говори́л по-ру́сски. Дя́дя Фёдор хоте́л взять его́ домо́й, но ма́ма не разреши́ла. Тогда́ Дя́дя Фёдор ушёл из до́ма. Вме́сте с Матро́скиным и соба́кой Ша́риком они́ реши́ли жить в ста́ром пусто́м до́ме в дере́вне Простоква́шино.По мно́гим кни́гам Успе́нского сня́ли мультфи́льмы, и мультфи́льмы э́ти о́чень популя́рны не то́лько в Росси́и. Наприме́р, Чебура́шку о́чень лю́бят в Япо́нии.\r\n\r\nИнтере́сно, что Эдуа́рд Успе́нский никогда́ не учи́лся писа́ть кни́ги: он по профе́ссии инжене́р и образова́ние получи́л в авиацио́нном институ́те.', '1.ogg', 'ادوارد اوسپنسکی نویسنده‌ی فوق‌العاده‌ی کودک و نوجوان اهل روسیه است.', '1.png', 'A1'),
(2, 'Мороз Иванович', 'В одно́м до́ме жи́ли две де́вочки – Рукоде́льница и Лени́вица. Рукоде́льница была́ у́мная де́вочка. Ра́но встава́ла, сама́ одева́лась и ра́зными дела́ми занима́лась.', '2.ogg', 'در یک خانه دو دختر زندگی می‌کردند - زن سوزن‌دوز و دختر تنبل.', 'text2.png', 'A2'),
(3, 'Каша из топора', 'Зако́нчил солда́т слу́жбу в а́рмии, и отпусти́ли его́ домо́й. В то вре́мя служи́ли до́лго – по 25 лет. Доро́га до до́ма да́льняя, уста́л солда́т, есть хо́чется.', '2.mp3', 'سرباز خدمتش را در ارتش تمام کرد و به خانه فرستاده شد.', 'Каша.png', 'B1');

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
(1, 'admin'),
(2, 'user');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `role` int NOT NULL,
  `avatar` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `display_name`, `email`, `password`, `role`, `avatar`) VALUES
(2, 'Ali', 'Ali@gmail.com', '$2b$10$NYgfJiY2RDI/AcLvfpSAy.1Kx1sH1yJedkQ3oQ7OUFueqaZF672zu', 2, 1),
(3, 'Shiny1333', 'shiny@gmail.com', '$2y$12$v8kFoY9C1eCPNvJ/MaKWBeQoB20CKUl5vtojeZmPjR4tabxobYS9e', 1, 1),
(4, 'Shiny1333', 'shiny@gmail.com', '1234567890', 2, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aerospace_categories`
--
ALTER TABLE `aerospace_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `aerospace_terms`
--
ALTER TABLE `aerospace_terms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `articles_type` (`type_id`),
  ADD KEY `articles_year` (`year`);
ALTER TABLE `articles` ADD FULLTEXT KEY `ft_search` (`title`,`summary`,`abstract`,`keywords`,`authors`);

--
-- Indexes for table `article_categories`
--
ALTER TABLE `article_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `article_category_link`
--
ALTER TABLE `article_category_link`
  ADD PRIMARY KEY (`article_id`,`category_id`),
  ADD KEY `acl_category` (`category_id`);

--
-- Indexes for table `article_tags`
--
ALTER TABLE `article_tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `article_tag_link`
--
ALTER TABLE `article_tag_link`
  ADD PRIMARY KEY (`article_id`,`tag_id`),
  ADD KEY `atl_tag` (`tag_id`);

--
-- Indexes for table `article_types`
--
ALTER TABLE `article_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `avatars`
--
ALTER TABLE `avatars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `clickable_dictionary`
--
ALTER TABLE `clickable_dictionary`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `historical_graph_links`
--
ALTER TABLE `historical_graph_links`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `historical_graph_nodes`
--
ALTER TABLE `historical_graph_nodes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `historical_life_reign`
--
ALTER TABLE `historical_life_reign`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `historical_media`
--
ALTER TABLE `historical_media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `historical_rulers`
--
ALTER TABLE `historical_rulers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `historical_sync_table`
--
ALTER TABLE `historical_sync_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `historical_terms`
--
ALTER TABLE `historical_terms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `historical_timeline_periods`
--
ALTER TABLE `historical_timeline_periods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `interactive_dictionaries`
--
ALTER TABLE `interactive_dictionaries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `interactive_words`
--
ALTER TABLE `interactive_words`
  ADD PRIMARY KEY (`id`),
  ADD KEY `word_topic` (`dictionary_id`);

--
-- Indexes for table `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `likes-users` (`user_id`),
  ADD KEY `like-interactive-dictionary` (`interactive_dictionary_id`),
  ADD KEY `like-visual-word` (`visual_word_id`),
  ADD KEY `likes_clickable` (`clickable_dictionary_id`),
  ADD KEY `likes_interact_word` (`interactive_word_id`);

--
-- Indexes for table `normalwords`
--
ALTER TABLE `normalwords`
  ADD PRIMARY KEY (`id`),
  ADD KEY `normalwords-categories` (`category`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_user` (`user_id`),
  ADD KEY `question_question` (`parent_id`);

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
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `users_roles` (`role`),
  ADD KEY `users_avatars` (`avatar`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aerospace_categories`
--
ALTER TABLE `aerospace_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `aerospace_terms`
--
ALTER TABLE `aerospace_terms`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `article_categories`
--
ALTER TABLE `article_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `article_tags`
--
ALTER TABLE `article_tags`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `article_types`
--
ALTER TABLE `article_types`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `avatars`
--
ALTER TABLE `avatars`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `clickable_dictionary`
--
ALTER TABLE `clickable_dictionary`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `historical_graph_links`
--
ALTER TABLE `historical_graph_links`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `historical_graph_nodes`
--
ALTER TABLE `historical_graph_nodes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `historical_life_reign`
--
ALTER TABLE `historical_life_reign`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `historical_media`
--
ALTER TABLE `historical_media`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `historical_rulers`
--
ALTER TABLE `historical_rulers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `historical_sync_table`
--
ALTER TABLE `historical_sync_table`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `historical_terms`
--
ALTER TABLE `historical_terms`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=155;

--
-- AUTO_INCREMENT for table `historical_timeline_periods`
--
ALTER TABLE `historical_timeline_periods`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `interactive_dictionaries`
--
ALTER TABLE `interactive_dictionaries`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `interactive_words`
--
ALTER TABLE `interactive_words`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=236;

--
-- AUTO_INCREMENT for table `likes`
--
ALTER TABLE `likes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `normalwords`
--
ALTER TABLE `normalwords`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `reading_answers`
--
ALTER TABLE `reading_answers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reading_interactives`
--
ALTER TABLE `reading_interactives`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `reading_questions`
--
ALTER TABLE `reading_questions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `reading_texts`
--
ALTER TABLE `reading_texts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `interactive_words`
--
ALTER TABLE `interactive_words`
  ADD CONSTRAINT `word_topic` FOREIGN KEY (`dictionary_id`) REFERENCES `interactive_dictionaries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `likes`
--
ALTER TABLE `likes`
  ADD CONSTRAINT `like-interactive-dictionary` FOREIGN KEY (`interactive_dictionary_id`) REFERENCES `interactive_dictionaries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `like-visual-word` FOREIGN KEY (`visual_word_id`) REFERENCES `normalwords` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `likes-users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `likes_clickable` FOREIGN KEY (`clickable_dictionary_id`) REFERENCES `clickable_dictionary` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `likes_interact_word` FOREIGN KEY (`interactive_word_id`) REFERENCES `interactive_words` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `normalwords`
--
ALTER TABLE `normalwords`
  ADD CONSTRAINT `normalwords-categories` FOREIGN KEY (`category`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `question_question` FOREIGN KEY (`parent_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `question_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_avatars` FOREIGN KEY (`avatar`) REFERENCES `avatars` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_roles` FOREIGN KEY (`role`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
