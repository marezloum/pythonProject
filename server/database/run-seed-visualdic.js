/**
 * Заполняет categories и clickable_dictionary для визуального словаря.
 * Запуск из папки server: npm run seed-visualdic
 */

const mysql = require("mysql2/promise");
const fs = require("fs");
const path = require("path");

const config = {
  host: "localhost",
  port: 3307,
  user: "root",
  password: "",
  database: "Lexoverse",
  multipleStatements: true,
};

const clientPublicImg = path.join(
  __dirname,
  "..",
  "..",
  "client",
  "public",
  "img"
);

function ensurePlaceholderImage() {
  const target = path.join(clientPublicImg, "grocery-store.jpg");
  if (fs.existsSync(target)) return;

  const candidates = ["2_big.jpg", "420-1.png", "1745915371831.jpg"];
  for (const name of candidates) {
    const src = path.join(clientPublicImg, name);
    if (fs.existsSync(src)) {
      fs.copyFileSync(src, target);
      console.log(`Создан placeholder: img/grocery-store.jpg (копия ${name})`);
      return;
    }
  }
  console.warn(
    "В client/public/img не найдено ни одного файла-кандидата для grocery-store.jpg — добавьте картинку вручную."
  );
}

async function run() {
  ensurePlaceholderImage();

  const sqlPath = path.join(__dirname, "seed-visualdic-minimal.sql");
  const sql = fs.readFileSync(sqlPath, "utf8");

  try {
    const conn = await mysql.createConnection(config);
    console.log("Подключено к Lexoverse...");
    await conn.query(sql);
    await conn.end();
    console.log("Готово: categories + clickable_dictionary.");
  } catch (err) {
    console.error("Ошибка:", err.message);
    process.exit(1);
  }
}

run();
