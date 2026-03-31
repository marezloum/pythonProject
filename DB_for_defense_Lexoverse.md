# DB для защиты: `Lexoverse` (MySQL)

Документ помогает объяснить структуру базы данных, связи между таблицами и откуда берутся значения в полях.

## 1. Где и как создается база

В проекте используется MySQL база `Lexoverse` (порт `3307`, пользователь `root`).

Заполнение идет в несколько этапов (скрипты описаны в `server/database/README.md` и `server/database/IMPORT_GUIDE.md`):

1) `init-base.sql` — создаёт базовые таблицы:
- `roles`, `avatars`, `users`
- `categories`, `normalwords`
- `interactive_dictionaries`, `interactive_words`
- `clickable_dictionary`
- `likes`
- `questions`

2) `init-thematic-dictionaries.sql` — создаёт и наполняет тематические словари:
- аэрокосмический: `aerospace_categories`, `aerospace_terms`
- исторический: `historical_terms` и дополнительные справочные/связанные таблицы (`historical_life_reign`, `historical_sync_table`, граф, медиа, периоды и т.д.)

3) `init-articles.sql` — создаёт таблицы статей и таблицы-связки:
- `articles`, `article_types`, `article_categories`, `article_tags`
- `article_category_link`, `article_tag_link`

4) `init-tests.sql` — создаёт тесты и (опционально) тестовых пользователей:
- грамматика: `grammer_categories`, `grammer_questions`, `grammer_answers`
- чтение: `reading_texts`, `reading_questions`, `reading_interactives`, `reading_answers`

5) `historical_dictionary_import.sql` — подгружает большой исторический датасет (заполняет поля, для которых в `POST /historical/term` логика вставки отсутствует).

Важно: при запуске сервера дополнительно вызывается `seedThematic.run()` (файл `server/seedThematicDictionaries.js`), который может досоздать таблицы тематических словарей и вставить учебные примеры (категории/термины и периоды), если данные еще не существуют.

## 2. Как приложение записывает данные (API → таблицы)

Все основные INSERT/UPDATE делаются из `server/app.js` (эндпоинты ниже — те, которые влияют на БД).

### 2.1. Пользователи и роли

1) `POST /signup` → INSERT в `users`
- берёт `displayName`, `email`, `password`
- хеширует пароль bcrypt
- выставляет `role=2` (обычный пользователь) и `avatar=1` (дефолт)

2) `POST /login` → SELECT из `users` + JOIN к `roles` и `avatars`

3) `POST /change-password` → UPDATE `users.password`

4) `POST /admin-change-password` → UPDATE `users.password`

5) `POST /change-role` → UPDATE `users.role` (с проверкой, чтобы не остался без админа)

6) `PUT /update-profile` → UPDATE `users.display_name` и (опционально) `users.password`

### 2.2. Обычные слова и категории

1) `POST /addcategory` → INSERT в `categories` (поле `image` заполняется через `multer`)

2) `POST /addnormalword` → INSERT в `normalwords`
- `image` и `video` кладутся `multer` в директории `client/public/img/` и `client/public/videos/`
- в БД сохраняется путь вида `/img/<filename>` и `/videos/<filename>`

3) `POST /category` (выдача) → SELECT с JOIN и COUNT лайков (таблица `likes`)

### 2.3. Интерактивные словари и слова

1) `POST /addinteractivedictionary` → INSERT в `interactive_dictionaries` (поля `name` и `image`)

2) `POST /addinteractiveword` → INSERT в `interactive_words`
- `image` загружается через `multer`, путь сохраняется в поле `interactive_words.image`
- `dictionary_id` приходит из тела запроса

### 2.4. Лайки

`POST /like` → INSERT в `likes`
- `user_id` берётся из JWT (`req.auth.sub`)
- объект лайка идентифицируется одним из nullable-полей:
  - `visual_word_id` для `normalwords`
  - `interactive_word_id` для `interactive_words`
  - `interactive_dictionary_id` для `interactive_dictionaries`
  - `clickable_dictionary_id` для `clickable_dictionary`

`DELETE /dislike/:id` → DELETE из `likes`
- проверка доступа: админ или владелец лайка

### 2.5. Вопросы (комментарии/ответы с деревом)

1) `POST /questions` → INSERT в `questions`
- `comment`, `parent_id` из тела запроса
- `user_id` из JWT
- добавление только для админа (`requireAdmin`)

2) `GET /my-questions` → SELECT из `questions` (строит дерево через `parent_id`)

### 2.6. Грамматика и чтение (результаты тестов)

1) `POST /tests/grammar/answer` → INSERT в `grammer_answers`
- `user_id` из JWT
- `liked_questions`, `questions`, `answers`, `answers_result` сохраняются как JSON-строки (через `JSON.stringify`)

2) `POST /tests/reading/answer` → INSERT в `reading_answers`
- `user_id` из JWT
- `reading_answers`, `interactive_answers` сохраняются JSON-строками
- `liked` сохраняется как `1/0`

### 2.7. Статьи

1) `GET /articles` и фильтры → SELECT из `articles` с EXISTS по link-таблицам

2) `POST /articles/:id/view` → UPDATE `articles.views_count`

3) `POST /articles/:id/download` → UPDATE `articles.downloads_count`

### 2.8. Тематические словари

Аэрокосмический:
- `POST /aerospace/category` → INSERT в `aerospace_categories`
- `POST /aerospace/term` → INSERT в `aerospace_terms`

Исторический:
- `POST /historical/term` → INSERT в:
  - `historical_terms`
  - `historical_media` (через загрузки и файлы)
  - `historical_graph_nodes` и `historical_graph_links` (из JSON `graph_nodes`/`graph_links`)
- В `POST /historical/term` **нет** вставки в `historical_life_reign` и `historical_sync_table`.
  Поэтому эти таблицы заполняются через импорт/дамп `historical_dictionary_import.sql`.

## 3. Таблица за таблицей: связи и откуда берутся поля

Ниже: краткая схема связей и поле → источник данных.

---

## 3.1 `roles`

Связи:
- `users.role` логически связан с `roles.id` (на практике используется `JOIN roles` при запросах пользователя).

Поля:
- `id` — задается в `init-base.sql` (вставка `1='admin'`, `2='user'`)
- `name` — из той же вставки (`admin`, `user`)

---

## 3.2 `avatars`

Связи:
- `users.avatar` → `avatars.id`

Поля:
- `id` — AUTO_INCREMENT, дефолтная запись появляется в `init-base.sql`
- `url` — дефолтная запись в `init-base.sql` (`/default-avatar.png`)

---

## 3.3 `users`

Связи:
- `role` → `roles.id`
- `avatar` → `avatars.id`
- `questions.user_id` → `users.id`
- `likes.user_id` → `users.id`
- `grammer_answers.user_id` → `users.id`
- `reading_answers.user_id` → `users.id`

Поля:
- `id` — AUTO_INCREMENT (генерируется MySQL)
- `display_name` — `POST /signup`, `PUT /update-profile`
- `email` — `POST /signup`, используется при `POST /login`
- `password` — bcrypt-hash из `POST /signup`, `POST /change-password`, `PUT /update-profile`
- `role` — выставляется в `POST /signup` как `2`, меняется в `POST /change-role`
- `avatar` — выставляется в `POST /signup` как `1`, в остальных запросах используется JOIN

---

## 3.4 `categories` (категории обычных слов)

Связи:
- `normalwords.category` → `categories.id`

Поля:
- `id` — AUTO_INCREMENT
- `name` — `POST /addcategory` (req.body `name`)
- `image` — файл из `POST /addcategory` (через `multer`), в БД сохраняется имя/путь

---

## 3.5 `normalwords` (обычные слова)

Связи:
- `normalwords.category` → `categories.id`
- `likes.visual_word_id` → `normalwords.id` (но FK в SQL может быть не задан: связь используется логически)

Поля:
- `id` — AUTO_INCREMENT
- `title` — `POST /addnormalword` (req.body `title`)
- `translate` — `POST /addnormalword` (req.body `translate`)
- `description` — `POST /addnormalword` (req.body `description`)
- `category` — `POST /addnormalword` (req.body `category`)
- `image` — файл из `POST /addnormalword`, путь вида `/img/<filename>`
- `video` — файл из `POST /addnormalword`, путь вида `/videos/<filename>`
- `tags` — `POST /addnormalword` (req.body `tags`, хранится строкой)
- `examples` — `POST /addnormalword` (req.body `examples`)

---

## 3.6 `interactive_dictionaries` (каталоги интерактивных словарей)

Связи:
- `interactive_words.dictionary_id` → `interactive_dictionaries.id`
- `likes.interactive_dictionary_id` → `interactive_dictionaries.id`

Поля:
- `id` — AUTO_INCREMENT
- `name` — `POST /addinteractivedictionary` (req.body `name`)
- `image` — файл из `POST /addinteractivedictionary` (через `multer`), в БД сохраняется имя/путь

---

## 3.7 `interactive_words` (интерактивные слова)

Связи:
- `dictionary_id` → `interactive_dictionaries.id`
- `likes.interactive_word_id` → `interactive_words.id`

Поля:
- `id` — AUTO_INCREMENT
- `title` — `POST /addinteractiveword`
- `translate` — `POST /addinteractiveword`
- `dictionary_id` — `POST /addinteractiveword` (req.body `dictionary`)
- `image` — файл из `POST /addinteractiveword` (через `multer`)
- `tags` — `POST /addinteractiveword`

---

## 3.8 `clickable_dictionary` (кликабельные словари/карты)

Связи:
- используется как объект лайка: `likes.clickable_dictionary_id` → `clickable_dictionary.id`
- выдача клиенту: `GET /clickable-dictionary/:id`, `GET /clickable-dictionaries`

Поля:
- `id` — AUTO_INCREMENT
- `imageSrc` — хранит имя/путь картинки; заполняется при импорт/ручном добавлении (в `init-base.sql` данные не вставляются)
- `title` — название словаря; заполняется при импорт/ручном добавлении
- `shapes` — структура кликабельных областей (JSON в формате `longtext`); заполняется при импорт/ручном добавлении

Почему важно сказать на защите:
- в текущем коде сервера есть только `GET` для чтения `clickable_dictionary`, но нет `POST` endpoint для добавления. Поэтому значения полей берутся из базы через SQL-импорт/предзаполнение дампом.

---

## 3.9 `likes`

Связи:
- `likes.user_id` → `users.id`
- лайк привязан к объекту через набор nullable-полей:
  - `visual_word_id` (normalwords)
  - `interactive_dictionary_id` (interactive_dictionaries)
  - `clickable_dictionary_id` (clickable_dictionary)
  - `interactive_word_id` (interactive_words)

Поля:
- `id` — AUTO_INCREMENT
- `user_id` — `POST /like` (JWT)
- `visual_word_id` — `POST /like` (если лайкают normalwords)
- `interactive_dictionary_id` — `POST /like`
- `clickable_dictionary_id` — `POST /like`
- `interactive_word_id` — `POST /like`

---

## 3.10 `questions` (вопросы/ответы с вложенностью)

Связи:
- `questions.user_id` → `users.id`
- древовидность: `questions.parent_id` → `questions.id` (логически; используется `parent_id IS NULL` для корней и `parent_id IS NOT NULL` для ответов)

Поля:
- `id` — AUTO_INCREMENT
- `comment` — `POST /questions` (req.body `comment`)
- `parent_id` — `POST /questions` (req.body `parent_id` или `null`)
- `user_id` — `POST /questions` (JWT)

---

## 3.11 `article_types`

Связи:
- `articles.type_id` → `article_types.id`

Поля:
- `id` — из `init-articles.sql` (вставки 1..4)
- `name` — из `init-articles.sql` (`Статья`, `Обзор`, `Исследование`, `Методика`)

---

## 3.12 `articles`

Связи:
- `type_id` → `article_types.id`
- категории: `article_category_link.article_id` → `articles.id`
- теги: `article_tag_link.article_id` → `articles.id`

Поля:
- `id` — AUTO_INCREMENT (или заданные значения в `init-articles.sql`)
- `title`, `title_en` — `init-articles.sql`
- `summary`, `abstract` и EN-версии — `init-articles.sql`
- `authors`, `authors_en` — `init-articles.sql`
- `affiliation`, `affiliation_en` — `init-articles.sql`
- `keywords`, `keywords_en` — `init-articles.sql`
- `image` — `init-articles.sql`
- `journal_name`, `journal_volume`, `journal_issue`, `journal_pages` — `init-articles.sql`
- `issn`, `udc`, `doi` — `init-articles.sql`
- `date_received`, `date_accepted`, `date_online` — `init-articles.sql`
- `year`, `month` — `init-articles.sql` (для фильтрации)
- `cc_license` — дефолт `CC BY` (в SQL)
- `views_count` — стартовое значение 0 из `init-articles.sql`, обновляется `POST /articles/:id/view`
- `downloads_count` — стартовое значение 0 из `init-articles.sql`, обновляется `POST /articles/:id/download`
- `type_id` — `init-articles.sql`
- `created_at`, `updated_at` — авто-значения SQL (`CURRENT_TIMESTAMP`, `ON UPDATE`)

---

## 3.13 `article_categories`

Связи:
- связь many-to-many через `article_category_link`

Поля:
- `id`, `name` — из `init-articles.sql`

---

## 3.14 `article_tags`

Связи:
- связь many-to-many через `article_tag_link`

Поля:
- `id`, `name` — из `init-articles.sql`

---

## 3.15 `article_category_link` и `article_tag_link`

Связи:
- many-to-many:
  - `article_category_link(article_id, category_id)`
  - `article_tag_link(article_id, tag_id)`

Поля:
- `article_id` — `init-articles.sql`
- `category_id` / `tag_id` — `init-articles.sql`

---

## 3.16 Тесты грамматики

### `grammer_categories`

Связи:
- `grammer_questions.category_id` → `grammer_categories.id`

Поля:
- `id`, `name` — `init-tests.sql`

### `grammer_questions`

Связи:
- `category_id` → `grammer_categories.id`

Поля:
- `id`, `question`, `options`, `correct_answer`, `category_id` — `init-tests.sql`

### `grammer_answers` (история ответов)

Связи:
- `user_id` → `users.id`

Поля:
- `id` — AUTO_INCREMENT
- `user_id` — `POST /tests/grammar/answer`
- `liked_questions` — `POST /tests/grammar/answer` (JSON-строка)
- `questions` — `POST /tests/grammar/answer` (JSON-строка)
- `answers` — `POST /tests/grammar/answer` (JSON-строка)
- `answers_result` — `POST /tests/grammar/answer` (JSON-строка)
- `updated_at`, `created_at` — формируются на сервере в `POST /tests/grammar/answer`

---

## 3.17 Тесты чтения

### `reading_texts`

Связи:
- `reading_questions.text_id` → `reading_texts.id`
- `reading_interactives.text_id` → `reading_texts.id`

Поля:
- `id`, `title`, `text`, `audio`, `translate`, `image`, `level` — `init-tests.sql`

### `reading_questions`

Связи:
- `text_id` → `reading_texts.id`

Поля:
- `id`, `text`, `options`, `correct_answer`, `text_id` — `init-tests.sql`

### `reading_interactives`

Связи:
- `text_id` → `reading_texts.id`

Поля:
- `id`, `passage`, `correct_answers`, `options`, `text_id` — `init-tests.sql`

### `reading_answers` (история ответов)

Связи:
- `user_id` → `users.id`
- `text_id` → `reading_texts.id`

Поля:
- `id` — AUTO_INCREMENT
- `user_id` — `POST /tests/reading/answer`
- `text_id` — `POST /tests/reading/answer`
- `reading_answers` — `POST /tests/reading/answer` (JSON-строка)
- `interactive_answers` — `POST /tests/reading/answer` (JSON-строка)
- `liked` — `POST /tests/reading/answer` (0/1)
- `updated_at`, `created_at` — формируются на сервере в `POST /tests/reading/answer`

---

## 3.18 Аэрокосмический словарь

### `aerospace_categories`

Связи:
- `aerospace_categories.parent_id` → `aerospace_categories.id` (иерархия подкатегорий)
- `aerospace_terms.category_id` → `aerospace_categories.id`

Поля:
- `id` — AUTO_INCREMENT (в init/seed)
- `name_ru`, `name_en`, `name_fa` — `init-thematic-dictionaries.sql` и/или `POST /aerospace/category`
- `parent_id` — из `init-thematic-dictionaries.sql` или при ручном добавлении
- `sort_order` — из SQL и/или из `POST /aerospace/category`

### `aerospace_terms`

Связи:
- `category_id` → `aerospace_categories.id`

Поля:
- `id` — AUTO_INCREMENT
- `sort_index` — `init-thematic-dictionaries.sql` и/или `POST /aerospace/term` (req.body `sort_index`)
- `term_ru`, `term_en`, `term_fa` — `POST /aerospace/term` (req.body)
- `definition_ru`, `definition_en`, `definition_fa` — `POST /aerospace/term`
- `category_id` — `POST /aerospace/term`
- `part_of_speech` — `POST /aerospace/term`
- `phonetic_ru`, `phonetic_en` — `POST /aerospace/term`
- `examples` — `POST /aerospace/term`
- `image` — обычно `NULL` на старте (т.к. `init-thematic-dictionaries.sql` и `seedAerospace` примеры не заполняют `image`, а в текущем `POST /aerospace/term` не предусмотрен upload/обработка файла)
- `difficulty_level` — обычно `NULL` на старте (т.к. seed/инициализация примеров его не задают; заполнение возможно только если в проекте предусмотрен отдельный импорт или расширение endpoint)
- `created_at` — дефолт SQL `CURRENT_TIMESTAMP`

---

## 3.19 Исторический словарь

### `historical_terms`

Связи:
- `historical_life_reign.term_id` → `historical_terms.id`
- `historical_sync_table.term_id` → `historical_terms.id`
- `historical_graph_nodes.term_id` → `historical_terms.id`
- `historical_graph_links.term_id` → `historical_terms.id`
- `historical_media.term_id` → `historical_terms.id`

Поля:
- `id` — AUTO_INCREMENT
- `sort_index` — `POST /historical/term` (req.body) и/или import
- `headword_ru` — `POST /historical/term` (обязательно)
- `stress` — `POST /historical/term` (опционально)
- `date_gregorian` — `POST /historical/term` (опционально)
- `date_solar` — `POST /historical/term` (опционально)
- `equivalent_fa` — `POST /historical/term` (обязательно)
- `qr_code` — `POST /historical/term` (опционально)
- `interpretation` — `POST /historical/term` (опционально)
- `short` — `POST /historical/term`
- `definition` — `POST /historical/term`
- `history` — `POST /historical/term`
- `image` — формируется из загруженного файла `image` в `POST /historical/term` (в БД путь)
- `created_at` — `CURRENT_TIMESTAMP`

### `historical_life_reign`

Связь:
- `term_id` → `historical_terms.id`

Откуда берутся данные:
- В текущем коде нет INSERT в `historical_life_reign` внутри `POST /historical/term`.
- Поэтому заполнение происходит через импорт `historical_dictionary_import.sql`.

Поля:
- `term_id` — импорт (связка по `historical_terms.id`)
- `life_birth`, `life_death` — импорт
- `reign_start`, `reign_end` — импорт
- `reign_note` — импорт
- `contemporaries_json` — импорт (JSON строка), далее в `GET /historical/term/:id` парсится в объект

### `historical_sync_table`

Связь:
- `term_id` → `historical_terms.id`

Откуда берутся данные:
- В текущем коде нет INSERT в `historical_sync_table` внутри `POST /historical/term`.
- Заполняется импортом `historical_dictionary_import.sql`.

Поля:
- `term_id` — импорт
- `iran` — импорт
- `russia` — импорт
- `years` — импорт
- `sort_order` — импорт (порядок отображения)

### `historical_graph_nodes`

Связи:
- `term_id` → `historical_terms.id` (`ON DELETE CASCADE`)

Откуда берутся данные:
- `POST /historical/term` получает JSON `graph_nodes`, парсит его и вставляет:
  - `label`, `x`, `y`, `node_type`, `date`, `description`, `sort_order`
  - `node_id` берётся из элемента JSON (`node_id`/`id`, если `node_id` не задан)

Поля:
- `term_id` — вставляется сервером из `termId`
- `node_id` — из `graph_nodes` JSON
- `label` — из `graph_nodes` JSON
- `x`, `y` — координаты из `graph_nodes` JSON (или 0 по умолчанию)
- `node_type` — из JSON (или дефолт `person` в схеме)
- `date` — из JSON
- `description` — из JSON
- `sort_order` — индекс узла при вставке

### `historical_graph_links`

Связи:
- `term_id` → `historical_terms.id` (`ON DELETE CASCADE`)

Откуда берутся данные:
- `POST /historical/term` получает JSON `graph_links`, парсит и вставляет:
  - `from_node`, `to_node`

Поля:
- `term_id` — сервер из `termId`
- `from_node` — из `graph_links` JSON
- `to_node` — из `graph_links` JSON

### `historical_media`

Связи:
- `term_id` → `historical_terms.id`

Откуда берутся данные:
- `POST /historical/term`:
  - принимает файлы `image`, `video`, `media` через `multer`
  - для каждого файла формирует `path` (например `/img/` или `/videos/` или `/documents/`)
  - добавляет записи в `historical_media`

Поля:
- `term_id` — сервер из `termId`
- `type` — определение типа файла (`image`/`video`/`document`)
- `label` — `originalname` из файла
- `path` — путь на сервер/в статику, формируется при загрузке
- `sort_order` — индекс в списке (порядок отображения)

### `historical_rulers`, `historical_timeline_periods`

Связь:
- напрямую с `historical_terms` в схеме SQL поле связи не задано (они отдельные справочники для интерфейса/таймлайна).

Откуда берутся:
- `historical_timeline_periods`:
  - в `init-thematic-dictionaries.sql` есть вставки периодов
  - дополнительно `seedThematic.run()` (функция `seedHistoricalPeriods`) подставляет примеры, если таблица пустая
- `historical_rulers`:
  - в текущих seed/инициализации (показанных скриптах) вставок нет
  - данные обычно приходят из исторического импорта (`historical_dictionary_import.sql`) или ручного заполнения

Поля:
- `historical_rulers`: `country`, `name`, `name_fa`, `dynasty`, `start_year`, `end_year`, `jalali_*`, `portrait`, `description`, `events`, `sort_order`
- `historical_timeline_periods`: `period`, `iran`, `russia`, `active`, `sort_order`

