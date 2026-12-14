-- Шаблоны запросов для курсового проекта.
-- Замените имена таблиц и полей под свою схему.

-- 1. Фильтр + соединение + сортировка
-- SELECT s.name AS stop, d.name AS district
-- FROM project.stop s
-- JOIN project.district d ON d.id = s.district_id
-- WHERE s.name ILIKE '%площадь%'
-- ORDER BY d.name, s.name;

-- 2. Агрегация с сохранением нулей
-- SELECT d.name, count(s.id) AS stops
-- FROM project.district d
-- LEFT JOIN project.stop s ON s.district_id = d.id
-- GROUP BY d.id, d.name
-- ORDER BY stops DESC;

-- 3. Пространственный предикат
-- SELECT d.name AS district, f.name AS facility
-- FROM project.district d
-- JOIN project.facility f ON ST_Contains(d.geom, f.geog::geometry);

-- 4. Расстояние/буфер
-- SELECT f.name, s.name AS stop
-- FROM project.facility f
-- JOIN project.stop s ON ST_DWithin(f.geog, s.geog, 500);

-- 5. Площадь/длина в метрах
-- SELECT name, round((ST_Area(geom::geography) / 1e6)::numeric, 2) AS km2
-- FROM project.district
-- ORDER BY km2 DESC;

-- 6. Проверка качества
-- SELECT id, ST_IsValidReason(geom)
-- FROM project.district
-- WHERE NOT ST_IsValid(geom);

-- 7. План запроса
-- EXPLAIN (ANALYZE, BUFFERS)
-- SELECT * FROM project.stop WHERE district_id = 1;
