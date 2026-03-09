-- ============================================================
-- Тематические словари: аэрокосмический и исторический
-- База: visualdic (MySQL)
-- Запуск: mysql -u root -P 3307 visualdic < server/database/init-thematic-dictionaries.sql
-- ============================================================

-- ==================== 1. АЭРОКОСМИЧЕСКИЙ СЛОВАРЬ ====================
-- Русско-английско-персидский учебный словарь аэрокосмических терминов

CREATE TABLE IF NOT EXISTS aerospace_categories (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name_ru VARCHAR(255) NOT NULL,
  name_en VARCHAR(255),
  name_fa VARCHAR(255),
  parent_id INT NULL,
  sort_order INT DEFAULT 0,
  FOREIGN KEY (parent_id) REFERENCES aerospace_categories(id)
);

CREATE TABLE IF NOT EXISTS aerospace_terms (
  id INT PRIMARY KEY AUTO_INCREMENT,
  sort_index INT NOT NULL DEFAULT 0,
  term_ru VARCHAR(255) NOT NULL,
  term_en VARCHAR(255),
  term_fa VARCHAR(255),
  definition_ru TEXT,
  definition_en TEXT,
  definition_fa TEXT,
  category_id INT,
  part_of_speech VARCHAR(50),
  phonetic_ru VARCHAR(255),
  phonetic_en VARCHAR(255),
  examples TEXT,
  image VARCHAR(255),
  difficulty_level TINYINT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES aerospace_categories(id),
  FULLTEXT INDEX ft_aerospace_search (term_ru, term_en, term_fa)
);

-- ==================== 2. ИСТОРИЧЕСКИЙ СЛОВАРЬ ====================
-- Русско-персидский словарь исторических терминов

CREATE TABLE IF NOT EXISTS historical_terms (
  id INT PRIMARY KEY AUTO_INCREMENT,
  sort_index INT NOT NULL DEFAULT 0,
  headword_ru VARCHAR(255) NOT NULL,
  stress VARCHAR(50),
  date_gregorian VARCHAR(100),
  date_solar VARCHAR(100),
  equivalent_fa VARCHAR(500) NOT NULL,
  qr_code VARCHAR(500),
  interpretation TEXT,
  short VARCHAR(500),
  definition TEXT,
  history TEXT,
  image VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FULLTEXT INDEX ft_historical_search (headword_ru, equivalent_fa, interpretation)
);

CREATE TABLE IF NOT EXISTS historical_life_reign (
  id INT PRIMARY KEY AUTO_INCREMENT,
  term_id INT NOT NULL,
  life_birth VARCHAR(255),
  life_death VARCHAR(255),
  reign_start VARCHAR(255),
  reign_end VARCHAR(255),
  reign_note VARCHAR(500),
  contemporaries_json TEXT,
  FOREIGN KEY (term_id) REFERENCES historical_terms(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS historical_sync_table (
  id INT PRIMARY KEY AUTO_INCREMENT,
  term_id INT NOT NULL,
  iran VARCHAR(255),
  russia VARCHAR(255),
  years VARCHAR(100),
  sort_order INT DEFAULT 0,
  FOREIGN KEY (term_id) REFERENCES historical_terms(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS historical_graph_nodes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  term_id INT NOT NULL,
  node_id VARCHAR(50),
  label VARCHAR(255),
  x INT DEFAULT 0,
  y INT DEFAULT 0,
  node_type ENUM('center', 'event', 'treaty', 'person') DEFAULT 'person',
  date VARCHAR(100),
  description TEXT,
  sort_order INT DEFAULT 0,
  FOREIGN KEY (term_id) REFERENCES historical_terms(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS historical_graph_links (
  id INT PRIMARY KEY AUTO_INCREMENT,
  term_id INT NOT NULL,
  from_node VARCHAR(50),
  to_node VARCHAR(50),
  FOREIGN KEY (term_id) REFERENCES historical_terms(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS historical_rulers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  country ENUM('ru', 'ir') NOT NULL,
  name VARCHAR(255) NOT NULL,
  name_fa VARCHAR(255),
  dynasty VARCHAR(255),
  start_year INT,
  end_year INT,
  jalali_start INT,
  jalali_end INT,
  portrait VARCHAR(50),
  description TEXT,
  events TEXT,
  sort_order INT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS historical_timeline_periods (
  id INT PRIMARY KEY AUTO_INCREMENT,
  period VARCHAR(50),
  iran VARCHAR(255),
  russia VARCHAR(255),
  active TINYINT DEFAULT 0,
  sort_order INT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS historical_media (
  id INT PRIMARY KEY AUTO_INCREMENT,
  term_id INT NOT NULL,
  type ENUM('image', 'video', 'document') DEFAULT 'image',
  label VARCHAR(255),
  path VARCHAR(500),
  sort_order INT DEFAULT 0,
  FOREIGN KEY (term_id) REFERENCES historical_terms(id) ON DELETE CASCADE
);

-- ==================== ТЕСТОВЫЕ ДАННЫЕ (опционально) ====================

-- Аэрокосмический: пример категории
INSERT IGNORE INTO aerospace_categories (id, name_ru, name_en, name_fa, sort_order) VALUES
(1, 'Аэродинамика', 'Aerodynamics', 'آیرودینامیک', 1),
(2, 'Двигатели', 'Propulsion', 'پیشرانش', 2),
(3, 'Навигация', 'Navigation', 'ناوبری', 3);

-- Аэрокосмический: примеры терминов
INSERT IGNORE INTO aerospace_terms (sort_index, term_ru, term_en, term_fa, category_id, definition_ru) VALUES
(1, 'Аэродинамика', 'Aerodynamics', 'آیرودینامیک', 1, 'Раздел механики, изучающий движение газов и сил, действующих на тела в потоке'),
(2, 'Подъёмная сила', 'Lift', 'نیروی برآر', 1, 'Сила, действующая на крыло и направленная перпендикулярно набегающему потоку'),
(3, 'Сопло', 'Nozzle', 'نازل', 2, 'Канал для ускорения потока газа в двигателе');

-- Исторический: примеры периодов
INSERT IGNORE INTO historical_timeline_periods (period, iran, russia, active, sort_order) VALUES
('862–1584', 'Саманиды, Сельджуки', 'Рюриковичи', 0, 1),
('1584–1721', 'Сефевиды', 'Рюриковичи, Романовы', 0, 2),
('1721–1917', 'Афшариды, Зенды, Каджары', 'Романовы', 1, 3),
('1917–1991', 'Пехлеви, Исламская Республика', 'СССР', 0, 4);
