-- Миграция: поддержка разных типов графов для исторического словаря
-- Запуск: mysql -u root -P 3307 Lexoverse < server/database/migration-add-graph-types.sql

USE Lexoverse;

-- Добавляем тип графа к узлам и связям
ALTER TABLE historical_graph_nodes 
  ADD COLUMN graph_type VARCHAR(50) DEFAULT 'connections' AFTER term_id;

ALTER TABLE historical_graph_links 
  ADD COLUMN graph_type VARCHAR(50) DEFAULT 'connections' AFTER term_id;

-- Примеры graph_type: 'connections', 'timeline', 'geography', 'family', 'events'
