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