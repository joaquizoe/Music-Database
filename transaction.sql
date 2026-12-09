/* transaction that groups 2 related queries together */
START TRANSACTION;


INSERT INTO Ratings (user_id, song_id, karaoke_rating, car_rating, shower_rating, workout_rating, energy_rating, relaxing_rating)
VALUES (1, 2005, 5, 5, 5, 5, 5, 1);


INSERT INTO Review (user_id, song_id, review_content)
VALUES (1, 2005, 'this song is super hype!');


COMMIT;






/* check constraint that makes sure ratings can only be ints greater or equal to 1 and less than or equal to 5 */
ALTER TABLE Ratings
ADD CONSTRAINT rating_values
CHECK (
karaoke_rating >= 1 AND karaoke_rating <=5 AND
car_rating >= 1 AND car_rating <=5 AND
shower_rating >= 1 AND shower_rating <=5 AND
workout_rating >= 1 AND workout_rating <=5 AND
energy_rating >= 1 AND energy_rating <=5 AND
relaxing_rating >= 1 AND relaxing_rating <=5
)


/*try to enter invalid rating with the following */




/* Set appropriate isolation level for a transaction */
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;


INSERT INTO Ratings (user_id, song_id, karaoke_rating, car_rating, shower_rating, workout_rating, energy_rating, relaxing_rating)
VALUES (3, 2006, 100, 100, 100, 100, 100, 100);


INSERT INTO Reviews (user_id, song_id, review_content)
VALUES (3, 2006, 'I wish I could rate it 100 stars!!');


ROLLBACK;
