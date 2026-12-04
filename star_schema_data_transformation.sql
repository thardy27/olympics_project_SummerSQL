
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


