-- ============================================================
-- Данные для ономасиологического визуального словаря (кликабельная картинка).
-- База: Lexoverse (как в server/db.js).
--
-- Запуск из папки server:
--   npm run seed-visualdic
--
-- Или вручную:
--   mysql -u root -P 3307 Lexoverse < database/seed-visualdic-minimal.sql
--
-- Картинка: imageSrc указывает на /img/grocery-store.jpg в client/public/img/
-- (при первом применении скрипта run-seed-visualdic.js кладётся копия существующего jpg).
--
-- Чтобы импортировать normalwords из visualdic (6).sql:
--   ALTER TABLE normalwords ADD COLUMN dictionary varchar(255) NULL AFTER description;
--   затем выполните INSERT INTO normalwords ... из дампа (после categories).
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO `categories` (`id`, `name`, `image`) VALUES
(1, 'Овощи', 'vegetables.png'),
(2, 'Фрукты', 'fruits.png'),
(3, 'Бытовая техника', 'bitovTekhnika.png'),
(4, 'Одежды', 'clothes.png'),
(5, 'Концелярии', 'chancellery.png'),
(8, 'Транспорт', 'transport.png'),
(9, 'Профессии', '1747370140934.jpeg')
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`), `image` = VALUES(`image`);

INSERT INTO `clickable_dictionary` (`id`, `imageSrc`, `title`, `shapes`) VALUES
(1, '/img/grocery-store.jpg', 'Овощи и фрукты', '[{\"top\": 12, \"left\": 15, \"title\": \"Тыква\", \"width\": 16, \"height\": 10}, {\"top\": 11, \"left\": 30, \"title\": \"Зеленый лук\", \"width\": 9, \"height\": 11}, {\"top\": 9, \"left\": 63, \"title\": \"Ананас\", \"width\": 12, \"height\": 13}, {\"top\": 11, \"left\": 75, \"title\": \"Огурец\", \"width\": 9, \"height\": 11}, {\"top\": 24, \"left\": 15, \"title\": \"Красный перец\", \"width\": 14, \"height\": 8}, {\"top\": 23, \"left\": 35, \"title\": \"Белокочанная капуста\", \"width\": 10, \"height\": 9}, {\"top\": 47, \"left\": 14, \"title\": \"Фасоль\", \"width\": 15, \"height\": 9}, {\"top\": 47, \"left\": 28, \"title\": \"Лук красный\", \"width\": 15, \"height\": 9}, {\"top\": 45, \"left\": 42, \"title\": \"Банан\", \"width\": 15, \"height\": 11}, {\"top\": 46, \"left\": 57, \"title\": \"Чеснок\", \"width\": 15, \"height\": 10}, {\"top\": 46, \"left\": 71, \"title\": \"Морковь\", \"width\": 15, \"height\": 10}, {\"top\": 55, \"left\": 12, \"title\": \"Огурец\", \"width\": 15, \"height\": 8}, {\"top\": 55, \"left\": 27, \"title\": \"Яблоко\", \"width\": 15, \"height\": 8}, {\"top\": 55, \"left\": 42, \"title\": \"Лимон\", \"width\": 15, \"height\": 8}, {\"top\": 55, \"left\": 58, \"title\": \"Баклажан\", \"width\": 15, \"height\": 8}, {\"top\": 55, \"left\": 73, \"title\": \"Апельсин\", \"width\": 15, \"height\": 8}, {\"top\": 62, \"left\": 8, \"title\": \"Лимон\", \"width\": 17, \"height\": 11}, {\"top\": 62, \"left\": 25, \"title\": \"Перец\", \"width\": 17, \"height\": 11}, {\"top\": 62, \"left\": 41, \"title\": \"Лук\", \"width\": 17, \"height\": 11}, {\"top\": 62, \"left\": 58, \"title\": \"Авокадо\", \"width\": 17, \"height\": 11}, {\"top\": 62, \"left\": 75, \"title\": \"Помидор\", \"width\": 17, \"height\": 11}]')
ON DUPLICATE KEY UPDATE `imageSrc` = VALUES(`imageSrc`), `title` = VALUES(`title`), `shapes` = VALUES(`shapes`);

SET FOREIGN_KEY_CHECKS = 1;
