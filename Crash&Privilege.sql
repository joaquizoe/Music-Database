CREATE TABLE CrashTest (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

START TRANSACTION;
INSERT INTO CrashTest
VALUES (1, 'Commited Artist');
COMMIT;

START TRANSACTION;
INSERT INTO CrashTest
VALUES (2, 'Uncommited Artist');

SELECT * FROM CrashTest;

CREATE USER 'user1'@'localhost'
IDENTIFIED BY 'password123';

GRANT SELECT ON music_db.artist
TO 'user1'@'localhost';

SELECT * FROM music_db.Artist;

REVOKE SELECT ON music_db.artist
FROM 'user1'@'localhost';

-- view exposing only selected artist columns
CREATE VIEW music_db.artist_public AS
SELECT artist_id, artist_name, monthly_listener
FROM music_db.artist;

-- user1 can read through the view only (user1 is created above)
GRANT SELECT ON music_db.artist_public
TO 'user1'@'localhost';

-- insert goes to the base table, not the view
INSERT INTO music_db.artist (artist_name, monthly_listener)
VALUES ('New Artist', 100);