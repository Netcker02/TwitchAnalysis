/*
    PARA PODER FAMILIARIZARNOS CON LOS DATOS
*/

SELECT channel, followers
FROM streamers2021
LIMIT 25;

SELECT DISTINCT language
FROM streamers2021;

SELECT DISTINCT most_streamed_game
FROM streamers2024;

/*
    Ahora hacemos uso de funciones
*/

SELECT AVG(average_viewers)
FROM streamers2021;

SELECT channel, MAX(followers_gained)
FROM streamers2021
GROUP BY channel
ORDER BY MAX(followers_gained) DESC
LIMIT 5;

/*
    Ahora queremos ver los juegos mas populares
    Podemos hacer uso de numeros en vez de llamar los headers de las columnas
*/

SELECT most_streamed_game, COUNT(*)
FROM streamers2024
GROUP BY most_streamed_game
ORDER BY COUNT(*) DESC;

SELECT most_streamed_game, COUNT(*)
FROM streamers2024
GROUP BY 1
ORDER BY 2 DESC
LIMIT 10;

/*
    Como pudimos ver cuando llamamos a los juegos mas jugados, tenemos VALORANT y Valorant tomados como juegos distintos pero siendo solo uno.
    Para corregir este error debemos:
*/

SELECT most_streamed_game, COUNT(*)
FROM streamers2024
WHERE most_streamed_game = 'VALORANT'
    OR most_streamed_game = 'Valorant';

/*
    Ahora si queremos la demografia al rededor de un juego deseado como league of legends, lo podemos hacer de la siguiente forma.
*/

SELECT language, COUNT(*)
FROM streamers2024
WHERE most_streamed_game = 'League of Legends'
GROUP BY 1          /* Aca el 1 hace referencia a la columna deseada 1 -> language */
ORDER BY 2 DESC;    /* Aca el 2 hace referencia a la columna deseada 2 -> COUNT(*) */

/*
    Si queremos ver que dia es la mejor opcion para transmitir:
*/

SELECT day_with_most_followers_gained, COUNT(*)
FROM streamers2024
GROUP BY 1
ORDER BY 2 DESC
LIMIT 3;

/*
    Si queremos agrupar los top games por generos de 2024
*/

SELECT most_streamed_game, COUNT(*)
FROM streamers2024
GROUP BY 1
ORDER BY 2 DESC
LIMIT 30;


SELECT
  CASE
    WHEN most_streamed_game = 'Just Chatting'
      THEN 'IRL'
    WHEN most_streamed_game = 'League of Legends' OR most_streamed_game = 'Dota 2'
      THEN 'MOBA'
    WHEN most_streamed_game = 'VALORANT' OR most_streamed_game = 'Valorant' OR most_streamed_game = 'Counter-Strike' OR most_streamed_game = 'Overwatch' OR most_streamed_game = 'Escape from Tarkov'
      THEN 'FPS'
    WHEN most_streamed_game = 'Minecraft' or most_streamed_game = 'Dead by Daylight'
      THEN 'Simulation'
    WHEN most_streamed_game = 'Fortnite' OR most_streamed_game = 'Apex Legends' OR most_streamed_game = 'Call of Duty: Warzone' OR most_streamed_game = 'PUBG: BATTLEGROUNDS'
      THEN 'Battle Royale'
    WHEN most_streamed_game = 'World of Warcraft'
      THEN 'MMO'
    WHEN most_streamed_game = 'Casino' OR most_streamed_game = 'Virtual Casino' OR most_streamed_game = 'Slots'
      THEN 'Gambling'
    WHEN most_streamed_game = 'Sports' OR most_streamed_game = 'FIFA 23' OR most_streamed_game = 'Rocket League'
      THEN 'Sports'
    WHEN most_streamed_game = 'Hearthstone' OR most_streamed_game = 'Teamfight Tactics' or most_streamed_game = 'Chess'
      THEN 'Strategy'
  ELSE 'Other'
  END AS 'genre',
  COUNT(*)
FROM streamers2024
GROUP BY 1
ORDER BY 2 DESC;