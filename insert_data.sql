-- insert_data.sql

-- Жанры
INSERT INTO genre (name) VALUES
('Рок'),
('Поп'),
('Хип-хоп');

-- Исполнители
INSERT INTO artist (name) VALUES
('Мумий Тролль'),
('Zemfira'),
('Баста'),
('Агата Кристи');

-- Связь исполнителей и жанров
INSERT INTO artist_genre (artist_id, genre_id) VALUES
(1, 1), -- Мумий Тролль → Рок
(2, 1), -- Zemfira → Рок
(3, 3), -- Баста → Хип-хоп
(4, 1); -- Агата Кристи → Рок

-- Альбомы
INSERT INTO album (title, release_year) VALUES
('Икра', 2019),
('Veni Vidi Vici', 2020),
('Сделано в СССР', 2018);

-- Связь исполнителей и альбомов
INSERT INTO artist_album (artist_id, album_id) VALUES
(1, 1), -- Мумий Тролль → Икра
(2, 2), -- Zemfira → Veni Vidi Vici
(4, 3); -- Агата Кристи → Сделано в СССР

-- Треки
INSERT INTO track (title, duration, album_id) VALUES
('Утекай', 245, 1),          -- 4:05
('Мой мармеладный', 210, 1), -- 3:30
('Прости меня моя любовь', 320, 2), -- 5:20
('Жить в кайф', 190, 2),     -- 3:10
('Опять метель', 275, 3),    -- 4:35
('Танец злобного гения', 200, 3); -- 3:20

-- Треки для проверки "целого слова" (должны попасть)
INSERT INTO track (title, duration, album_id) VALUES
('my', 180, 1),
('my own', 200, 1),
('own my', 190, 1),
('oh my god', 210, 1),
('Мой', 170, 1),
('Это мой день', 220, 1);

-- Треки, которые НЕ должны попасть
INSERT INTO track (title, duration, album_id) VALUES
('myself', 185, 1),
('by myself', 195, 1),
('bemy self', 175, 1),
('myself by', 205, 1),
('by myself by', 215, 1),
('beemy', 165, 1),
('premyne', 175, 1);

-- Сборники
INSERT INTO compilation (title, release_year) VALUES
('Хиты 2018', 2018),
('Лучшее 2019', 2019),
('Чарт 2020', 2020),
('Русский рок', 2021);

-- Связь сборников и треков
INSERT INTO compilation_track (compilation_id, track_id) VALUES
(1, 5), -- Хиты 2018 → Опять метель
(1, 6), -- Хиты 2018 → Танец злобного гения
(2, 1), -- Лучшее 2019 → Утекай
(2, 2), -- Лучшее 2019 → Мой мармеладный
(3, 3), -- Чарт 2020 → Прости меня моя любовь
(4, 1), -- Русский рок → Утекай
(4, 4); -- Русский рок → Жить в кайф