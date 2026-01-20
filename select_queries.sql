-- select_queries.sql

-- ЗАДАНИЕ 2

-- 1. Название и продолжительность самого длительного трека
SELECT title, duration FROM track
ORDER BY duration DESC
LIMIT 1;

-- 2. Название треков, продолжительность которых не менее 3,5 минут (210 сек)
SELECT title FROM track
WHERE duration >= 210;

-- 3. Названия сборников, вышедших в период с 2018 по 2020 год включительно
SELECT title FROM compilation
WHERE release_year BETWEEN 2018 AND 2020;

-- 4. Исполнители, чьё имя состоит из одного слова
SELECT name FROM artist
WHERE name NOT LIKE '% %';

-- 5. Название треков, которые содержат слово «мой» или «my» (регистронезависимо)
SELECT title FROM track
WHERE LOWER(title) LIKE '%мой%' OR LOWER(title) LIKE '%my%';


-- ЗАДАНИЕ 3

-- 1. Количество исполнителей в каждом жанре
SELECT g.name, COUNT(ag.artist_id) AS artist_count
FROM genre g
JOIN artist_genre ag ON g.id = ag.genre_id
GROUP BY g.name;

-- 2. Количество треков, вошедших в альбомы 2019–2020 годов
SELECT COUNT(t.id) AS track_count
FROM track t
JOIN album a ON t.album_id = a.id
WHERE a.release_year IN (2019, 2020);

-- 3. Средняя продолжительность треков по каждому альбому
SELECT a.title, AVG(t.duration) AS avg_duration
FROM album a
JOIN track t ON a.id = t.album_id
GROUP BY a.title;

-- 4. Все исполнители, которые не выпустили альбомы в 2020 году
SELECT DISTINCT ar.name
FROM artist ar
WHERE ar.id NOT IN (
    SELECT aa.artist_id
    FROM artist_album aa
    JOIN album al ON aa.album_id = al.id
    WHERE al.release_year = 2020
);

-- 5. Названия сборников, в которых присутствует конкретный исполнитель (например, "Мумий Тролль")
SELECT DISTINCT c.title
FROM compilation c
JOIN compilation_track ct ON c.id = ct.compilation_id
JOIN track t ON ct.track_id = t.id
JOIN album al ON t.album_id = al.id
JOIN artist_album aa ON al.id = aa.album_id
JOIN artist ar ON aa.artist_id = ar.id
WHERE ar.name = 'Мумий Тролль';


-- ЗАДАНИЕ 4 (необязательное)

-- 1. Названия альбомов, в которых присутствуют исполнители более чем одного жанра
-- (в текущих данных такого нет, поэтому добавим временно связь: Zemfira → Поп)
-- Но чтобы не менять данные, покажем запрос, который будет работать при наличии таких данных:
SELECT DISTINCT a.title
FROM album a
JOIN artist_album aa ON a.id = aa.album_id
JOIN artist ar ON aa.artist_id = ar.id
JOIN artist_genre ag ON ar.id = ag.artist_id
GROUP BY a.id, a.title
HAVING COUNT(DISTINCT ag.genre_id) > 1;

-- 2. Наименования треков, которые не входят в сборники
SELECT t.title
FROM track t
LEFT JOIN compilation_track ct ON t.id = ct.track_id
WHERE ct.track_id IS NULL;

-- 3. Исполнитель(и), написавшие самый короткий по продолжительности трек
SELECT ar.name
FROM artist ar
JOIN artist_album aa ON ar.id = aa.artist_id
JOIN album al ON aa.album_id = al.id
JOIN track t ON al.id = t.album_id
WHERE t.duration = (SELECT MIN(duration) FROM track);

-- 4. Названия альбомов, содержащих наименьшее количество треков
WITH album_track_counts AS (
    SELECT a.id, a.title, COUNT(t.id) AS track_count
    FROM album a
    LEFT JOIN track t ON a.id = t.album_id
    GROUP BY a.id, a.title
)
SELECT title
FROM album_track_counts
WHERE track_count = (SELECT MIN(track_count) FROM album_track_counts);