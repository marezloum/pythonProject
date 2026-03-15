# Исторический словарь: изображения, видео и графы

## Текущая структура БД

### Изображения и видео

| Таблица/поле | Назначение |
|--------------|------------|
| `historical_terms.image` | Главное фото термина |
| `historical_media` | Дополнительные медиа: `type` (image/video/document), `label`, `path`, `sort_order` |

### Графы

| Таблица | Назначение |
|---------|------------|
| `historical_graph_nodes` | Узлы: `node_id`, `label`, `node_type` (person/event/treaty/center), `date`, `description` |
| `historical_graph_links` | Связи: `from_node`, `to_node` |

---

## Как добавить медиа к термину

### Новые термины
Используйте форму **«Добавить термин»** (`/add-historical-term`):
- **Главное фото** — одно изображение
- **Видео** — одно основное видео
- **Доп. медиа** — несколько файлов (фото, видео, PDF)

### Существующие термины (импортированные из SQL)
Сейчас нет формы редактирования. Варианты:

1. **Добавить endpoint PATCH** `/historical/term/:id` для обновления медиа
2. **Вручную** через SQL:
   ```sql
   -- Главное фото
   UPDATE historical_terms SET image = '/img/abbas-mirza.jpg' WHERE id = 1;
   
   -- Доп. медиа
   INSERT INTO historical_media (term_id, type, label, path, sort_order) 
   VALUES (1, 'image', 'Портрет', '/img/abbas-portrait.jpg', 0);
   INSERT INTO historical_media (term_id, type, label, path, sort_order) 
   VALUES (1, 'video', 'Документальный фильм', '/videos/abbas-doc.mp4', 1);
   ```

---

## Разные типы графов

Чтобы у одного термина было несколько графов (связи, хронология, география и т.д.):

1. Выполните миграцию:
   ```bash
   mysql -u root -P 3307 visualdic < server/database/migration-add-graph-types.sql
   ```

2. Добавьте поле `graph_type` в API и форму:
   - `connections` — сеть связей (по умолчанию)
   - `timeline` — хронологический граф
   - `geography` — географический
   - `family` — родственные связи

3. На странице термина группируйте узлы/связи по `graph_type` и отображайте отдельными блоками.

---

## Структура папок для медиа

Файлы сохраняются в:
- `/client/public/img/` — изображения
- `/client/public/videos/` — видео
- `/client/public/documents/` — документы (PDF и т.д.)

Пути в БД: `/img/filename.jpg`, `/videos/filename.mp4`
