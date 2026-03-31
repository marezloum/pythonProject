/**
 * Сброс пароля пользователя в MySQL (bcrypt), если вход не проходит из-за старого хеша.
 *
 * Запуск из папки server:
 *   node scripts/set-password.js shiny@gmail.com НовыйПароль123
 *
 * Требуется тот же MySQL, что в db.js (Lexoverse, порт 3307).
 */
const bcrypt = require("bcrypt");
const path = require("path");

// eslint-disable-next-line import/no-dynamic-require
const db = require(path.join(__dirname, "..", "db.js"));

function normalizeEmail(email) {
  if (email == null || typeof email !== "string") return "";
  return email.trim().toLowerCase();
}

async function main() {
  const [, , emailArg, newPassword] = process.argv;
  if (!emailArg || !newPassword) {
    console.error("Использование: node scripts/set-password.js <email> <новый_пароль>");
    process.exit(1);
  }
  const email = normalizeEmail(emailArg);
  const hash = await bcrypt.hash(String(newPassword).trim(), 10);
  const sql = "UPDATE users SET password = ? WHERE LOWER(TRIM(email)) = ?";
  db.query(sql, [hash, email], (err, result) => {
    if (err) {
      console.error(err);
      process.exit(1);
    }
    if (result.affectedRows === 0) {
      console.error("Пользователь не найден:", email);
      process.exit(1);
    }
    console.log("Пароль обновлён для", email);
    process.exit(0);
  });
}

main();
