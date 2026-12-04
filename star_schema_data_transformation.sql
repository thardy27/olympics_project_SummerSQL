
-- ATHLETES --

INSERT INTO DIM_ATHLETES
SELECT DISTINCT
    ID as athlete_id,
    name,
    sex,
    height,
    weight
FROM STG_OLYMPICS
;
-- TEAMS --

INSERT INTO DIM_TEAMS
WITH team_distinct as (
SELECT DISTINCT
    team,
    noc,
    noc_region,
    noc_notes
FROM STG_OLYMPICS
)

select 
    row_number () over(order by team) as team_id,
    *
from team_distinct
;

-- GAMES --

INSERT INTO DIM_GAMES
with year_distinct as (
SELECT DISTINCT
    year,
    season,
    city
FROM STG_OLYMPICS
)

SELECT
    ROW_NUMBER () OVER (ORDER BY year) AS game_id,
    *
FROM year_distinct
;

-- EVENTS --
INSERT INTO DIM_EVENTS
with event_distinct as (
SELECT DISTINCT
    event,
    sport
FROM stg_olympics
)

SELECT
    ROW_NUMBER () OVER (ORDER BY event) as event_id,
    *
FROM event_distinct
;

-- RESULTS -- 

INSERT INTO FACT_RESULTS
SELECT
    ROW_NUMBER () OVER (order by 2,3,4,5,6,7) AS RESULT_ID,
    athlete_id,
    age,
    team_id,
    game_id,
    event_id,
    medal
FROM STG_OLYMPICS O
JOIN DIM_ATHLETES A
    ON O.ID = A.ATHLETE_ID
JOIN DIM_EVENTS   E
    ON O.EVENT = E.EVENT
JOIN DIM_GAMES    G
    ON O.YEAR = G.YEAR
JOIN DIM_TEAMS    T
    ON O.TEAM = T.TEAM
    ;