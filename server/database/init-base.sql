-- ============================================================
-- Базовые таблицы для Lexoverse (users, categories, словари и т.д.)
-- Запуск: mysql -u root -P 3307 Lexoverse < server/database/init-base.sql
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- --------------------------------------------------------
-- Пользователи и роли
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS roles (
  id int NOT NULL AUTO_INCREMENT,
  name varchar(50) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT IGNORE INTO roles (id, name) VALUES (1, 'admin'), (2, 'user');

CREATE TABLE IF NOT EXISTS avatars (
  id int NOT NULL AUTO_INCREMENT,
  url varchar(500) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT IGNORE INTO avatars (id, url) VALUES (1, '/default-avatar.png');

CREATE TABLE IF NOT EXISTS users (
  id int NOT NULL AUTO_INCREMENT,
  display_name varchar(255) NOT NULL,
  email varchar(255) NOT NULL,
  password varchar(255) NOT NULL,
  role int NOT NULL DEFAULT 2,
  avatar int DEFAULT 1,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Словари и категории
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS categories (
  id int NOT NULL AUTO_INCREMENT,
  name varchar(255) NOT NULL,
  image varchar(255) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS normalwords (
  id int NOT NULL AUTO_INCREMENT,
  title varchar(255) NOT NULL,
  translate varchar(500) DEFAULT NULL,
  description text,
  category int DEFAULT NULL,
  image varchar(255) DEFAULT NULL,
  video varchar(255) DEFAULT NULL,
  tags varchar(500) DEFAULT NULL,
  examples text,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS interactive_dictionaries (
  id int NOT NULL AUTO_INCREMENT,
  name varchar(255) NOT NULL,
  image varchar(255) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS interactive_words (
  id int NOT NULL AUTO_INCREMENT,
  title varchar(255) NOT NULL,
  translate varchar(500) DEFAULT NULL,
  dictionary_id int DEFAULT NULL,
  image varchar(255) DEFAULT NULL,
  tags varchar(500) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS clickable_dictionary (
  id int NOT NULL AUTO_INCREMENT,
  imageSrc varchar(500) DEFAULT NULL,
  title varchar(255) DEFAULT NULL,
  shapes longtext,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS likes (
  id int NOT NULL AUTO_INCREMENT,
  user_id int NOT NULL,
  visual_word_id int DEFAULT NULL,
  interactive_dictionary_id int DEFAULT NULL,
  clickable_dictionary_id int DEFAULT NULL,
  interactive_word_id int DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS questions (
  id int NOT NULL AUTO_INCREMENT,
  comment text NOT NULL,
  parent_id int DEFAULT NULL,
  user_id int NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

SET FOREIGN_KEY_CHECKS = 1;
