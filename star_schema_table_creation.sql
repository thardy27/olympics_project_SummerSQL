
-- Results (FACT TABLE) --

create or replace table fact_results (
    result_id       integer,
    athlete_id      integer,
    age             integer,
    team_id         integer,
    game_id         integer,
    event_id        integer,
    medal           varchar(6)
)
;
-- Athletes (DIM TABLE) --

CREATE OR REPLACE TABLE dim_athletes (
    athlete_id      integer,        
    name            varchar(90),
    sex             varchar(2),
    height          integer,
    weight          integer
)
;
-- Teams (DIM TABLE) -- 

CREATE or replace table dim_teams (
    team_id         integer,
    team            varchar(50),
    noc             varchar(3),
    noc_region      varchar(32),
    noc_notes       varchar(30)
)
;
-- Games (DIM TABLE) --

create or replace table dim_games (
    game_id         integer,
    year            integer,
    season          varchar(6),
    city            varchar(15)
)
;
-- Events (DIM TABLE) --

create or replace table dim_events (
    event_id        integer,
    event           varchar(90),
    sport           varchar(25)
)
;