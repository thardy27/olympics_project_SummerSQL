
-- ATHLETES --

ALTER TABLE DIM_ATHLETES ADD PRIMARY KEY (athlete_id);

-- EVENTS --
ALTER TABLE dim_events ADD PRIMARY KEY (event_id);

-- GAMES --
ALTER TABLE DIM_GAMES ADD PRIMARY KEY (game_id);

-- TEAMS --
ALTER TABLE DIM_TEAMS ADD PRIMARY KEY (team_id);

-- RESULTS --

ALTER TABLE fact_results ADD PRIMARY KEY (result_id);
ALTER TABLE fact_results ADD foreign KEY (athlete_id) references dim_athletes (athlete_id);
ALTER TABLE fact_results ADD foreign KEY (event_id) references dim_events (event_id);
ALTER TABLE fact_results ADD foreign KEY (game_id) references dim_games (game_id);
ALTER TABLE fact_results ADD foreign KEY (team_id) references dim_teams (team_id);




