/**
 * Миграция данных из PHP Laravel проекта в основной MySQL проект
 *
 * Поддерживает два источника:
 * 1. MySQL (если PHP проект использует MySQL) - укажите SOURCE в конфиге
 * 2. SQLite (если PHP проект использует SQLite) - укажите path к database.sqlite
 *
 * Запуск: node database/migrate-from-php.js
 */

const mysql = require("mysql2/promise");

// ============ КОНФИГУРАЦИЯ ============
const SOURCE = {
  // Вариант A: PHP проект на MySQL
  type: "mysql",
  config: {
    host: "127.0.0.1",
    port: 3307, // Тот же порт, что и основной проект (если один MySQL)
    user: "root",
    password: "",
    database: "php_second_project", // БД PHP проекта из .env
  },
};

const TARGET = {
  host: "localhost",
  port: 3307,
  user: "root",
  password: "",
  database: "visualdic",
};

// Если PHP использует SQLite, установите: npm install better-sqlite3
// и раскомментируйте блок SOURCE_SQLITE ниже
// const SOURCE_SQLITE = {
//   path: "D:/4 course/pythonProject/phpSecondProject/database/database.sqlite",
// };

// ============ МИГРАЦИЯ ============
async function migrate() {
  let sourceConn;
  const targetConn = await mysql.createConnection(TARGET);

  try {
    if (SOURCE.type === "mysql") {
      sourceConn = await mysql.createConnection(SOURCE.config);
      console.log("Подключено к MySQL (источник):", SOURCE.config.database);
    } else {
      throw new Error("Для SQLite установите better-sqlite3 и настройте SOURCE_SQLITE");
    }

    console.log("Подключено к MySQL (цель):", TARGET.database);

    // 1. Получаем пользователей из источника
    const [sourceUsers] = await sourceConn.execute(
      "SELECT id, display_name, email, password, role FROM users"
    );
    console.log(`Найдено пользователей: ${sourceUsers.length}`);

    if (sourceUsers.length === 0) {
      console.log("Нет пользователей для миграции.");
      return;
    }

    // 2. Проверяем таблицу roles в целевой БД
    const [roles] = await targetConn.execute("SELECT id, name FROM roles");
    const roleMap = {};
    roles.forEach((r) => (roleMap[r.name] = r.id));
    console.log("Роли в целевой БД:", roleMap);

    // Маппинг: PHP role 1 = admin, 2 = user (или наоборот - проверьте в PHP)
    const phpRoleToName = { 1: "admin", 2: "user" };

    const userIdMap = {}; // old_id -> new_id

    for (const u of sourceUsers) {
      const roleName = phpRoleToName[u.role] || "user";
      const roleId = roleMap[roleName] || roleMap["user"] || 2;

      const [existing] = await targetConn.execute(
        "SELECT id FROM users WHERE email = ?",
        [u.email]
      );

      if (existing.length) {
        userIdMap[u.id] = existing[0].id;
      } else {
        const [result] = await targetConn.execute(
          "INSERT INTO users (display_name, email, password, role, avatar) VALUES (?, ?, ?, ?, 1)",
          [u.display_name, u.email, u.password, roleId]
        );
        userIdMap[u.id] = result.insertId;
      }
    }
    console.log("Пользователи перенесены. Маппинг ID:", userIdMap);

    // 3. Получаем вопросы (user_questions или questions)
    let sourceQuestions = [];
    try {
      [sourceQuestions] = await sourceConn.execute(
        "SELECT id, comment, parent_id, user_id FROM user_questions"
      );
    } catch (e) {
      try {
        [sourceQuestions] = await sourceConn.execute(
          "SELECT id, comment, parent_id, user_id FROM questions"
        );
      } catch (e2) {
        console.log("Таблица вопросов не найдена в источнике.");
      }
    }

    if (sourceQuestions.length > 0) {
      // Таблица questions должна существовать в visualdic

      const questionIdMap = {};

      for (const q of sourceQuestions) {
        const newUserId = userIdMap[q.user_id];
        if (!newUserId) {
          console.warn(`Пропуск вопроса ${q.id}: пользователь ${q.user_id} не найден`);
          continue;
        }

        const newParentId = q.parent_id ? (questionIdMap[q.parent_id] || null) : null;

        const [res] = await targetConn.execute(
          "INSERT INTO questions (comment, parent_id, user_id) VALUES (?, ?, ?)",
          [q.comment, newParentId, newUserId]
        );
        questionIdMap[q.id] = res.insertId;
      }
      console.log(`Вопросов перенесено: ${Object.keys(questionIdMap).length}`);
    }

    console.log("\nМиграция завершена успешно.");
  } catch (err) {
    console.error("Ошибка миграции:", err.message);
  } finally {
    if (sourceConn) await sourceConn.end();
    await targetConn.end();
  }
}

migrate();
