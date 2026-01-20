-- create_tables.sql

CREATE TABLE IF NOT EXISTS genre (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS artist (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS artist_genre (
    artist_id INTEGER REFERENCES artist(id) ON DELETE CASCADE,
    genre_id INTEGER REFERENCES genre(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);

CREATE TABLE IF NOT EXISTS album (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    release_year INTEGER NOT NULL CHECK (release_year > 0)
);

CREATE TABLE IF NOT EXISTS artist_album (
    artist_id INTEGER REFERENCES artist(id) ON DELETE CASCADE,
    album_id INTEGER REFERENCES album(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, album_id)
);

CREATE TABLE IF NOT EXISTS track (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    duration INTEGER NOT NULL CHECK (duration > 0), -- в секундах
    album_id INTEGER REFERENCES album(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS compilation (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    release_year INTEGER NOT NULL CHECK (release_year > 0)
);

CREATE TABLE IF NOT EXISTS compilation_track (
    compilation_id INTEGER REFERENCES compilation(id) ON DELETE CASCADE,
    track_id INTEGER REFERENCES track(id) ON DELETE CASCADE,
    PRIMARY KEY (compilation_id, track_id)
);