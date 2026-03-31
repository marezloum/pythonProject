/**
 * Импорт базовых таблиц в Lexoverse (users, categories, словари).
 * Запуск: node database/run-init-base.js (из папки server)
 * Или: npm run init-base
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

async function run() {
  const sqlPath = path.join(__dirname, "init-base.sql");
  const sql = fs.readFileSync(sqlPath, "utf8");

  try {
    const conn = await mysql.createConnection(config);
    console.log("Подключено к Lexoverse...");
    await conn.query(sql);
    await conn.end();
    console.log("Базовые таблицы успешно созданы.");
  } catch (err) {
    console.error("Ошибка:", err.message);
    process.exit(1);
  }
}

run();
