-- Athletes Investigation --

SELECT 
    ID as athlete_id,
    COUNT(DISTINCT NAME)
from STG_OLYMPICS
group by ID
having  COUNT(DISTINCT NAME) > 1
;

-- Teams Invetigation --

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

-- Games Investigation --

SELECT distinct
    games,
    year,
    season,
    city
FROM stg_olympics