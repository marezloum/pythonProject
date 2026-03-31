/**
 * Начальная загрузка данных для тематических словарей.
 * Создаёт таблицы при первом запуске и добавляет тестовые данные.
 */
const db = require("./db");

const CREATE_TABLES = [
  `CREATE TABLE IF NOT EXISTS aerospace_categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name_ru VARCHAR(255) NOT NULL,
    name_en VARCHAR(255),
    name_fa VARCHAR(255),
    parent_id INT NULL,
    sort_order INT DEFAULT 0
  )`,
  `CREATE TABLE IF NOT EXISTS aerospace_terms (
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
  )`,
  `CREATE TABLE IF NOT EXISTS historical_terms (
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
  )`,
  `CREATE TABLE IF NOT EXISTS historical_life_reign (
    id INT PRIMARY KEY AUTO_INCREMENT,
    term_id INT NOT NULL,
    life_birth VARCHAR(255),
    life_death VARCHAR(255),
    reign_start VARCHAR(255),
    reign_end VARCHAR(255),
    reign_note VARCHAR(500),
    contemporaries_json TEXT
  )`,
  `CREATE TABLE IF NOT EXISTS historical_sync_table (
    id INT PRIMARY KEY AUTO_INCREMENT,
    term_id INT NOT NULL,
    iran VARCHAR(255),
    russia VARCHAR(255),
    years VARCHAR(100),
    sort_order INT DEFAULT 0
  )`,
  `CREATE TABLE IF NOT EXISTS historical_graph_nodes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    term_id INT NOT NULL,
    node_id VARCHAR(50),
    label VARCHAR(255),
    x INT DEFAULT 0,
    y INT DEFAULT 0,
    node_type VARCHAR(20) DEFAULT 'person',
    date VARCHAR(100),
    description TEXT,
    sort_order INT DEFAULT 0
  )`,
  `CREATE TABLE IF NOT EXISTS historical_graph_links (
    id INT PRIMARY KEY AUTO_INCREMENT,
    term_id INT NOT NULL,
    from_node VARCHAR(50),
    to_node VARCHAR(50)
  )`,
  `CREATE TABLE IF NOT EXISTS historical_rulers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    country VARCHAR(10) NOT NULL,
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
  )`,
  `CREATE TABLE IF NOT EXISTS historical_timeline_periods (
    id INT PRIMARY KEY AUTO_INCREMENT,
    period VARCHAR(50),
    iran VARCHAR(255),
    russia VARCHAR(255),
    active TINYINT DEFAULT 0,
    sort_order INT DEFAULT 0
  )`,
  `CREATE TABLE IF NOT EXISTS historical_media (
    id INT PRIMARY KEY AUTO_INCREMENT,
    term_id INT NOT NULL,
    type VARCHAR(20) DEFAULT 'image',
    label VARCHAR(255),
    path VARCHAR(500),
    sort_order INT DEFAULT 0
  )`,
];

function createTablesIfNeeded(callback) {
  let i = 0;
  function runNext() {
    if (i >= CREATE_TABLES.length) return callback();
    db.query(CREATE_TABLES[i++], (err) => {
      if (err) console.log("[Seed] Create table:", err.message);
      runNext();
    });
  }
  runNext();
}

function seedAerospace(callback) {
  db.query("SELECT COUNT(*) as c FROM aerospace_categories", (err, res) => {
    if (err) {
      console.log("[Seed] Таблицы тематических словарей не найдены. Запустите: mysql -u root -P 3307 Lexoverse < server/database/init-thematic-dictionaries.sql");
      return callback();
    }
    if (res[0].c > 0) {
      return callback();
    }

    const categories = [
      [1, "Аэродинамика", "Aerodynamics", "آیرودینامیک", null, 1],
      [2, "Двигатели", "Propulsion", "پیشرانش", null, 2],
      [3, "Навигация", "Navigation", "ناوبری", null, 3],
    ];

    const terms = [
      [1, "Аэродинамика", "Aerodynamics", "آیرودینامیک", "Раздел механики, изучающий движение газов и сил, действующих на тела в потоке", null, null, 1, null, null, null, null, null],
      [2, "Подъёмная сила", "Lift", "نیروی برآر", "Сила, действующая на крыло и направленная перпендикулярно набегающему потоку", null, null, 1, null, null, null, null, null],
      [3, "Сопло", "Nozzle", "نازل", "Канал для ускорения потока газа в двигателе", null, null, 2, null, null, null, null, null],
    ];

    db.query(
      "INSERT INTO aerospace_categories (id, name_ru, name_en, name_fa, parent_id, sort_order) VALUES ?",
      [categories.map((c) => [c[0], c[1], c[2], c[3], c[4], c[5]])],
      (err1) => {
        if (err1) {
          console.error("[Seed] Aerospace categories:", err1.message);
          return callback();
        }
        db.query(
          "INSERT INTO aerospace_terms (sort_index, term_ru, term_en, term_fa, definition_ru, definition_en, definition_fa, category_id, part_of_speech, phonetic_ru, phonetic_en, examples, image, difficulty_level) VALUES ?",
          [terms.map((t) => [t[0], t[1], t[2], t[3], t[4], t[5], t[6], t[7], t[8], t[9], t[10], t[11], t[12], t[13]])],
          (err2) => {
            if (err2) console.error("[Seed] Aerospace terms:", err2.message);
            else console.log("[Seed] Аэрокосмический словарь: добавлены 3 категории и 3 термина");
            callback();
          }
        );
      }
    );
  });
}

function seedHistorical(callback) {
  db.query("SELECT COUNT(*) as c FROM historical_terms", (err, res) => {
    if (err) return callback();
    if (res[0].c > 0) {
      return seedHistoricalPeriods(callback);
    }

    const terms = [
      [1, "Аббас Мирза", null, "1789–1833", null, "عباس میرزا", null, "Наследный принц Ирана, главнокомандующий в русско-персидских войнах", "عباس میرزا فرزند فتحعلی شاه قاجار و فرمانده سپاه ایران در جنگ‌های ایران و روسیه است.", null, null],
      [2, "Александр I", null, "1777–1825", null, "الکساندر یکم", null, "Император Всероссийский в эпоху русско-персидских войн", "Александр I Павлович — император России с 1801 по 1825 год. Проводил активную внешнюю политику на Кавказе и в Персии.", null, null],
      [3, "Боярин", null, "", null, "بویار", null, "Представитель высшей аристократии в Древней Руси и Московском государстве", "Боярин — член старшей дружины князя, позднее представитель высшей аристократии. В персидских источниках часто переводится как «замин дар бозورг».", null, null],
      [4, "Гюлистанский мир", null, "1813", null, "عهدنامه گلستان", null, "Договор между Россией и Ираном, завершивший первую русско-персидскую войну", "Гюлистанский мирный договор 1813 года закрепил переход к России части Закавказья (Дагестан, Грузия, Абхазия и др.).", null, null],
      [5, "Туркманчайский мир", null, "1828", null, "عهدنامه ترکمانچای", null, "Договор 1828 года, завершивший вторую русско-персидскую войну", "Туркманчайский договор закрепил переход к России Эриванского и Нахичеванского ханств.", null, null],
    ];

    db.query(
      "INSERT INTO historical_terms (sort_index, headword_ru, stress, date_gregorian, date_solar, equivalent_fa, qr_code, short, interpretation, definition, history) VALUES ?",
      [terms.map((t) => [t[0], t[1], t[2], t[3], t[4], t[5], t[6], t[7], t[8], t[9], t[10]])],
      (err2) => {
        if (err2) console.error("[Seed] Historical terms:", err2.message);
        else console.log("[Seed] Исторический словарь: добавлены 5 терминов");
        seedHistoricalPeriods(callback);
      }
    );
  });
}

function seedHistoricalPeriods(callback) {
  db.query("SELECT COUNT(*) as c FROM historical_timeline_periods", (err, res) => {
    if (err) return callback();
    if (res[0].c > 0) return callback();

    const periods = [
      ["862–1584", "Саманиды, Сельджуки", "Рюриковичи", 0, 1],
      ["1584–1721", "Сефевиды", "Рюриковичи, Романовы", 0, 2],
      ["1721–1917", "Афшариды, Зенды, Каджары", "Романовы", 1, 3],
      ["1917–1991", "Пехлеви, Исламская Республика", "СССР", 0, 4],
    ];

    db.query(
      "INSERT INTO historical_timeline_periods (period, iran, russia, active, sort_order) VALUES ?",
      [periods.map((p) => [p[0], p[1], p[2], p[3], p[4]])],
      (err2) => {
        if (err2) console.error("[Seed] Historical periods:", err2.message);
        else console.log("[Seed] Исторический словарь: добавлены 4 периода");
        callback();
      }
    );
  });
}

function run() {
  createTablesIfNeeded(() => seedAerospace(() => seedHistorical(() => {})));
}

module.exports = { run };
