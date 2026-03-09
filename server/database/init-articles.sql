-- ============================================================
-- Таблицы статей для visualdic
-- Запуск: npm run init-articles (из папки server)
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- --------------------------------------------------------
-- 1. Типы статей
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS article_types (
  id int NOT NULL AUTO_INCREMENT,
  name varchar(100) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT IGNORE INTO article_types (id, name) VALUES
(1, 'Статья'),
(2, 'Обзор'),
(3, 'Исследование'),
(4, 'Методика');

-- --------------------------------------------------------
-- 2. Категории статей
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS article_categories (
  id int NOT NULL AUTO_INCREMENT,
  name varchar(100) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT IGNORE INTO article_categories (id, name) VALUES
(1, 'Грамматика'),
(2, 'Лексика'),
(3, 'Методика'),
(4, 'Пунктуация'),
(5, 'Фразеология');

-- --------------------------------------------------------
-- 3. Теги статей
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS article_tags (
  id int NOT NULL AUTO_INCREMENT,
  name varchar(100) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT IGNORE INTO article_tags (id, name) VALUES
(1, 'русский как иностранный'),
(2, 'персидский язык'),
(3, 'сопоставительная лингвистика'),
(4, 'методика преподавания'),
(5, 'вид глагола'),
(6, 'деловое общение'),
(7, 'фразеологизмы');

-- --------------------------------------------------------
-- 4. Основная таблица статей
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS articles (
  id int NOT NULL AUTO_INCREMENT,
  title varchar(500) NOT NULL,
  title_en varchar(500) DEFAULT NULL,
  summary text,
  abstract text,
  abstract_en text,
  authors varchar(500) NOT NULL,
  authors_en varchar(500) DEFAULT NULL,
  affiliation text,
  affiliation_en text,
  keywords varchar(500) DEFAULT NULL,
  keywords_en varchar(500) DEFAULT NULL,
  image varchar(255) DEFAULT NULL,
  journal_name varchar(255) DEFAULT NULL,
  journal_volume varchar(50) DEFAULT NULL,
  journal_issue varchar(50) DEFAULT NULL,
  journal_pages varchar(50) DEFAULT NULL,
  issn varchar(50) DEFAULT NULL,
  udc varchar(100) DEFAULT NULL,
  doi varchar(255) DEFAULT NULL,
  date_received date DEFAULT NULL,
  date_accepted date DEFAULT NULL,
  date_online date DEFAULT NULL,
  year int DEFAULT NULL,
  month int DEFAULT NULL,
  cc_license varchar(20) DEFAULT 'CC BY',
  views_count int NOT NULL DEFAULT 0,
  downloads_count int NOT NULL DEFAULT 0,
  type_id int DEFAULT 1,
  created_at datetime DEFAULT CURRENT_TIMESTAMP,
  updated_at datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY articles_type (type_id),
  KEY articles_year (year),
  FULLTEXT KEY ft_search (title, summary, abstract, keywords, authors)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- 5. Связь статья-категория
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS article_category_link (
  article_id int NOT NULL,
  category_id int NOT NULL,
  PRIMARY KEY (article_id, category_id),
  KEY acl_category (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- 6. Связь статья-тег
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS article_tag_link (
  article_id int NOT NULL,
  tag_id int NOT NULL,
  PRIMARY KEY (article_id, tag_id),
  KEY atl_tag (tag_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- 7. Тестовые данные
-- --------------------------------------------------------
INSERT IGNORE INTO articles (id, title, title_en, summary, abstract, abstract_en, authors, authors_en, affiliation, affiliation_en, keywords, keywords_en, year, month, type_id, journal_name, journal_volume, journal_issue, journal_pages, issn, udc, doi, date_received, date_accepted, date_online) VALUES
(1, 'Грамматика русского языка: вид глагола и персидские эквиваленты', 'Russian Verb Aspect and Persian Equivalents: Grammar and Teaching',
'В статье рассматриваются соответствия между категорией вида в русском языке и способами её передачи в персидском. Анализируются типичные ошибки персоязычных учащихся. Приводятся рекомендации по подаче материала в учебных целях.',
'В статье рассматриваются соответствия между грамматической категорией вида в русском языке и способами её передачи в персидском. Отмечается, что отсутствие грамматической категории вида в персидском создаёт устойчивые трудности для персоязычных учащихся. Анализируются типичные ошибки в употреблении видовых форм русского глагола и предлагаются рекомендации по подаче материала в учебных целях. Исследование опирается на корпус учебных текстов и данные опроса преподавателей РКИ. Делается вывод о целесообразности последовательного введения видовых пар с опорой на персидские перифразы и контекст.',
'The article examines correspondences between the grammatical category of aspect in Russian and the ways it is expressed in Persian. The absence of a grammatical aspect category in Persian is shown to cause persistent difficulties for Persian-speaking learners. Typical errors in the use of Russian aspectual forms are analysed and teaching recommendations are offered. The study draws on a corpus of teaching texts and a survey of teachers of Russian as a foreign language. It is concluded that introducing aspectual pairs with support from Persian paraphrases and context is advisable.',
'И.В. Павленко, В.С. Егорова', 'Irina V. Pavlenko, Valentina S. Egorova',
'Национальный исследовательский университет «Высшая школа экономики», г. Москва, Россия', 'National Research University Higher School of Economics, Moscow, Russia',
'вид глагола; персидский язык; русский как иностранный; грамматика; сопоставительная лингвистика; методика преподавания.', 'verb aspect; Persian; Russian as a foreign language; grammar; contrastive linguistics; teaching methodology.',
2024, 3, 1, 'Вестник образования и науки. Русский язык как иностранный', '15', '1', '133–143', '2500-4255', '372.881.1', '10.17150/2500-4255.2021.15(1).133-143', '2019-10-31', '2021-02-19', '2021-03-09'),
(2, 'Лексика делового общения: русско-персидские соответствия', 'Business Communication Lexicon: Russian-Persian Equivalents',
'Обзор лексических средств делового общения в русском и персидском языках. Практические рекомендации для переводчиков и бизнес-коммуникации.',
'Обзор лексических средств делового общения в русском и персидском языках. Практические рекомендации для переводчиков и бизнес-коммуникации.',
'Review of lexical means of business communication in Russian and Persian. Practical recommendations for translators and business communication.',
'Петров А.В.', 'Petrov A.V.',
'Московский государственный университет', 'Moscow State University',
'деловое общение; лексика; перевод; персидский язык.', 'business communication; lexicon; translation; Persian.',
2024, 5, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Фразеологизмы в русском и персидском: сопоставительный анализ', 'Phraseologisms in Russian and Persian: Contrastive Analysis',
'Сопоставительный анализ фразеологизмов русского и персидского языков. Выявление общих и специфических черт.',
'Сопоставительный анализ фразеологизмов русского и персидского языков. Выявление общих и специфических черт.',
'Contrastive analysis of phraseologisms in Russian and Persian. Identification of common and specific features.',
'Сидорова Е.Н.', 'Sidorova E.N.',
'Санкт-Петербургский государственный университет', 'Saint Petersburg State University',
'фразеологизмы; сопоставительный анализ; русский язык; персидский язык.', 'phraseologisms; contrastive analysis; Russian; Persian.',
2023, 11, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'Типичные ошибки персоязычных учащихся в русской пунктуации', 'Typical Punctuation Errors of Persian-Speaking Learners of Russian',
'Методические рекомендации по преодолению пунктуационных ошибок у персоязычных учащихся.',
'Методические рекомендации по преодолению пунктуационных ошибок у персоязычных учащихся.',
'Methodological recommendations for overcoming punctuation errors among Persian-speaking learners.',
'Козлова О.П.', 'Kozlova O.P.',
'Российский университет дружбы народов', 'Российский университет дружбы народов',
'пунктуация; методика; русский как иностранный; персоязычные учащиеся.', 'punctuation; methodology; Russian as a foreign language; Persian-speaking learners.',
2023, 7, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT IGNORE INTO article_category_link (article_id, category_id) VALUES
(1, 1), (1, 3),
(2, 2),
(3, 2), (3, 5),
(4, 4), (4, 3);

INSERT IGNORE INTO article_tag_link (article_id, tag_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5),
(2, 6), (2, 2),
(3, 7), (3, 3), (3, 2),
(4, 1), (4, 4);

SET FOREIGN_KEY_CHECKS = 1;
