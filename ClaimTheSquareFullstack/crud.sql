/* 
CRUD = 
Create  = legge til noe  = INSERT INTO  (parallelt HTTP-verb: POST)
Read    = lese           = SELECT       (parallelt HTTP-verb: GET)
Update  = endre          = UPDATE       (parallelt HTTP-verb: PUT og PATCH)
Delete  = slette         = DELETE       (parallelt HTTP-verb: DELETE)
*/

/* DELETE */
DELETE FROM TextObject
WHERE [Index] = 10

/* UPDATE */

UPDATE TextObject
SET Text = 'Terje', ForeColor = 'white'

UPDATE TextObject
SET Text = 'Terje', ForeColor = 'white'
WHERE [Index] = 10


/* CREATE */

INSERT INTO TextObject
VALUES (10, 'Hei', 'orange', 'gray')

INSERT INTO  TextObject ([Text], [Index])
VALUES ('Terje', 100)



/* SELECT */

/* Enkleste versjon - * => alle kolonner */
SELECT * FROM TextObject

/* Velge kolonner = "projeksjon" = array.map i JavaScript = SELECT i LINQ/C# */
SELECT [Index], ForeColor, BackColor FROM TextObject

/* Velge rader = seleksjon = array.filter i JavaScript = WHERE i LINQ/C# */
SELECT *
FROM TextObject
WHERE [Index] = 3

SELECT *
FROM TextObject
WHERE [Index] < 3

SELECT BackColor
FROM TextObject
WHERE ForeColor = 'yellow'