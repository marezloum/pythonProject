# Миграция базы данных из PHP Laravel в основной проект

## Обзор

Основной проект использует **MySQL** (база `visualdic`, порт 3307).  
PHP Laravel проект может использовать **MySQL** или **SQLite**.

---

## Импорт тестов из SQL-дампа (php_second_project (3).sql)

Если у вас есть дамп `php_second_project (3).sql` с базой тестов:

```bash
cd "D:\4 course\pythonProject"
mysql -u root -P 3307 -h 127.0.0.1 visualdic < server/database/init-tests.sql
```

Скрипт `init-tests.sql` добавляет в visualdic:
- **grammer_categories** — категории грамматики (Существительные, Прилагательные и т.д.)
- **grammer_questions** — вопросы с вариантами ответов
- **grammer_answers** — история ответов пользователей
- **reading_texts** — тексты для чтения
- **reading_questions** — вопросы по текстам
- **reading_interactives** — интерактивные пропуски в текстах
- **reading_answers** — история ответов по чтению

Также добавляются пользователи (id 2, 3) для связи с историей ответов, если эти id свободны.

---

## Вариант 1: PHP проект на MySQL

Если оба проекта на MySQL, можно использовать скрипт миграции.

### Шаги

1. **Настройте конфигурацию** в `migrate-from-php.js`:
   - `SOURCE.config` — параметры БД PHP проекта (host, port, database, user, password)
   - `TARGET` — параметры основной БД (уже настроены под visualdic)

2. **Убедитесь, что в PHP проекте есть таблицы:**
   - `users` (display_name, email, password, role)
   - `user_questions` или `questions` (comment, parent_id, user_id)

3. **Запустите миграцию:**
   ```bash
   cd server
   node database/migrate-from-php.js
   ```

4. **Маппинг ролей:** В PHP: `role = 1` → admin, `role = 2` → user.  
   Скрипт сопоставляет их с таблицей `roles` в visualdic.

---

## Вариант 2: PHP проект на SQLite

Если PHP использует SQLite (`database/database.sqlite`):

### Шаг 1: Экспорт из SQLite

```bash
# Установите sqlite3 (если нет)
# Windows: скачайте с sqlite.org
# Linux: sudo apt install sqlite3

cd phpSecondProject
sqlite3 database/database.sqlite
```

В консоли SQLite:
```sql
.mode insert users
.output users_export.sql
SELECT * FROM users;

.mode insert user_questions
.output questions_export.sql
SELECT * FROM user_questions;
.quit
```

### Шаг 2: Адаптация и импорт в MySQL

Создайте файл `import-to-mysql.sql` и адаптируйте экспорт:
- Замените `user_questions` на `questions` (если в main проекте таблица называется так)
- Добавьте `avatar` в INSERT для users (значение 1)
- Проверьте соответствие `role` (1→admin, 2→user)

Пример:
```sql
INSERT INTO users (display_name, email, password, role, avatar)
SELECT display_name, email, password, role, 1 FROM ...;
```

Импорт:
```bash
mysql -u root -P 3307 -h 127.0.0.1 visualdic < import-to-mysql.sql
```

---

## Вариант 3: Ручной экспорт/импорт через phpMyAdmin или DBeaver

1. **Экспорт из PHP БД:**
   - Таблица `users` → CSV или SQL
   - Таблица `user_questions` → CSV или SQL

2. **Импорт в visualdic:**
   - Убедитесь, что в `users` есть колонка `avatar` (значение по умолчанию 1)
   - Переименуйте `user_questions` в `questions` при импорте
   - Проверьте, что `role` соответствует таблице `roles` (id 1 = admin, 2 = user)

---

## Структура таблиц

### Основной проект (visualdic)

**users:** id, display_name, email, password, role, avatar  
**questions:** id, comment, parent_id, user_id  
**roles:** id, name (admin, user)

### PHP Laravel

**users:** id, display_name, email, password, role  
**user_questions:** id, comment, parent_id, user_id

---

## Важно

- Пароли в обоих проектах хешируются через bcrypt — их можно переносить без изменений.
- При дублировании email скрипт использует существующего пользователя.
- Для вложенных ответов (parent_id) скрипт сохраняет корректную иерархию через маппинг ID.
