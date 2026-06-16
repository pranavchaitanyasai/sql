SELECT player_name,
       country,
       goals,
       AVG(goals) OVER
       (
           PARTITION BY country
       ) AS avg_goals_country
FROM players;


SELECT player_name,
       country,
       goals,
       ROW_NUMBER() OVER
       (
           PARTITION BY country
           ORDER BY goals DESC\
       ) AS row_num
FROM players;

SELECT player_name,
       goals,
       FIRST_VALUE(player_name)
       OVER(ORDER BY goals DESC) AS top_scorer
FROM players;