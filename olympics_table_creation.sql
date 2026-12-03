-- Raw Investigation --

SELECT 
    max(length(id)),
    max(length(NAME)),
    max(length(AGE)),
    max(length(height)),
    max(length(weight)),
    max(length(team)),
    max(length(noc)),
    max(length(games)),
    max(length(year)),
    max(length(season)),
    max(length(city)),
    max(length(sport)),
    max(length(event)),
    max(length(medal)),
    max(length(noc_region)),
    max(length(noc_notes))
FROM TIL_PORTFOLIO_PROJECTS.WILLS_B2S.OLYMPICS_RAW
;


CREATE OR REPLACE TABLE STG_OLYMPICS (
    id              integer,
    name            varchar(90),
    sex             varchar(2),
    age             integer,
    height          integer,
    weight          integer,
    team            varchar(50),
    noc             varchar(3),
    games           varchar(12),
    year            integer,
    season          varchar(6),
    city            varchar(15),
    sport           varchar(25),
    event           varchar(90),
    medal           varchar(6),
    noc_region      varchar(32),
    noc_notes       varchar(30)
)
;

-- DATA INSERTION --

INSERT INTO stg_olympics
SELECT *
FROM TIL_PORTFOLIO_PROJECTS.WILLS_B2S.OLYMPICS_RAW
;
