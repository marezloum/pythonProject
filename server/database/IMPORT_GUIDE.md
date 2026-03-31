# Импорт данных в базу Lexoverse

После создания пустой базы данных `Lexoverse` выполните импорт **в указанном порядке**.

---

## Вариант 1: Через npm (рекомендуется)

Из папки `server`:

```bash
cd server

# 1. Базовые таблицы (users, categories, normalwords, likes и т.д.)
npm run init-base

# 1b. Визуальный кликабельный словарь (categories + clickable_dictionary)
npm run seed-visualdic

# 2. Тематические словари (аэрокосмический, исторический)
mysql -u root -P 3307 Lexoverse < database/init-thematic-dictionaries.sql

# 3. Статьи
npm run init-articles

# 4. Тесты (грамматика, чтение)
npm run init-tests

# 5. Исторический словарь — данные (много статей)
mysql -u root -P 3307 Lexoverse < ../historical_dictionary_import.sql
```

---

## Вариант 2: Через MySQL CLI

```bash
# 1. Базовые таблицы
mysql -u root -P 3307 Lexoverse < server/database/init-base.sql

# 1b. Визуальный словарь (или: npm run seed-visualdic из папки server)
mysql -u root -P 3307 Lexoverse < server/database/seed-visualdic-minimal.sql

# 2. Тематические словари
mysql -u root -P 3307 Lexoverse < server/database/init-thematic-dictionaries.sql

# 3. Статьи
mysql -u root -P 3307 Lexoverse < server/database/init-articles.sql

# 4. Тесты
mysql -u root -P 3307 Lexoverse < server/database/init-tests.sql

# 5. Исторический словарь (данные)
mysql -u root -P 3307 Lexoverse < historical_dictionary_import.sql
```

---

## Вариант 3: Один bash/cmd скрипт

Windows (PowerShell, из корня проекта):

```powershell
mysql -u root -P 3307 Lexoverse < server/database/init-base.sql
mysql -u root -P 3307 Lexoverse < server/database/seed-visualdic-minimal.sql
mysql -u root -P 3307 Lexoverse < server/database/init-thematic-dictionaries.sql
mysql -u root -P 3307 Lexoverse < server/database/init-articles.sql
mysql -u root -P 3307 Lexoverse < server/database/init-tests.sql
mysql -u root -P 3307 Lexoverse < historical_dictionary_import.sql
```

---

## Что импортируется

| Скрипт | Таблицы / данные |
|--------|------------------|
| init-base | users, roles, avatars, categories, normalwords, interactive_dictionaries, interactive_words, clickable_dictionary, likes, questions |
| seed-visualdic-minimal | Категории и одна запись «Овощи и фрукты» в clickable_dictionary (страница /clickable-visual-dictionary) |
| init-thematic-dictionaries | aerospace_categories, aerospace_terms, historical_* (с тестовыми данными) |
| init-articles | article_types, article_categories, article_tags, articles |
| init-tests | grammer_categories, grammer_questions, reading_texts и др. + тестовые пользователи |
| historical_dictionary_import | Много статей исторического словаря (русско-персидский) |

---

## Параметры подключения

- **Host:** localhost  
- **Port:** 3307  
- **Database:** Lexoverse  
- **User:** root  
