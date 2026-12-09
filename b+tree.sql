-- create B+ tree index:
CREATE INDEX idx_song_duration
ON Song(song_duration);

ANALYZE TABLE Song;

SHOW INDEX FROM Song;

-- look up song with duration of 210 secs:
-- O(log_B N) cost
EXPLAIN
SELECT song_id, song_duration
FROM Song
WHERE song_duration = 210;

-- range query: songs with duration from 200 to 205 secs:
-- O(log_B N + T/B) cost
EXPLAIN 
SELECT song_id, song_duration
FROM Song
WHERE song_duration BETWEEN 200 AND 205;

-- insert: add a song:
-- O(log_B N) cost
START TRANSACTION;

INSERT INTO Song (song_name, song_duration, genre, album_id)
VALUES ('last sprint lets go', 203, 'Pop', 1);

SELECT song_id, song_name, song_duration
FROM Song
WHERE song_name = 'last sprint lets go';

ROLLBACK;

-- check index:
EXPLAIN
SELECT song_id, song_duration
FROM Song IGNORE INDEX (idx_song_duration)
WHERE song_duration BETWEEN 200 AND 205;