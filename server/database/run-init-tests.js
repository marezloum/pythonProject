/**
 * Импорт тестов в visualdic без mysql CLI.
 * Запуск: node database/run-init-tests.js
 * (из папки server)
 */

const mysql = require("mysql2/promise");
const fs = require("fs");
const path = require("path");

const config = {
  host: "localhost",
  port: 3307,
  user: "root",
  password: "",
  database: "visualdic",
  multipleStatements: true,
};

async function run() {
  const sqlPath = path.join(__dirname, "init-tests.sql");
  const sql = fs.readFileSync(sqlPath, "utf8");

  try {
    const conn = await mysql.createConnection(config);
    console.log("Подключено к visualdic...");
    await conn.query(sql);
    await conn.end();
    console.log("Тесты успешно добавлены в базу данных.");
  } catch (err) {
    console.error("Ошибка:", err.message);
    process.exit(1);
  }
}

run();
