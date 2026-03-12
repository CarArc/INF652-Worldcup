DROP DATABASE IF EXISTS worldcup;
CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8';
\connect worldcup

CREATE TABLE teams (
  team_id SERIAL PRIMARY KEY,
  name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE games (
  game_id SERIAL PRIMARY KEY,
  year INT NOT NULL,
  round VARCHAR(60) NOT NULL,
  winner_id INT NOT NULL REFERENCES teams(team_id),
  opponent_id INT NOT NULL REFERENCES teams(team_id),
  winner_goals INT NOT NULL,
  opponent_goals INT NOT NULL
);

INSERT INTO teams(team_id, name) VALUES (1, 'France');
INSERT INTO teams(team_id, name) VALUES (2, 'Croatia');
INSERT INTO teams(team_id, name) VALUES (3, 'Belgium');
INSERT INTO teams(team_id, name) VALUES (4, 'England');
INSERT INTO teams(team_id, name) VALUES (5, 'Russia');
INSERT INTO teams(team_id, name) VALUES (6, 'Sweden');
INSERT INTO teams(team_id, name) VALUES (7, 'Brazil');
INSERT INTO teams(team_id, name) VALUES (8, 'Uruguay');
INSERT INTO teams(team_id, name) VALUES (9, 'Colombia');
INSERT INTO teams(team_id, name) VALUES (10, 'Switzerland');
INSERT INTO teams(team_id, name) VALUES (11, 'Japan');
INSERT INTO teams(team_id, name) VALUES (12, 'Mexico');
INSERT INTO teams(team_id, name) VALUES (13, 'Denmark');
INSERT INTO teams(team_id, name) VALUES (14, 'Spain');
INSERT INTO teams(team_id, name) VALUES (15, 'Portugal');
INSERT INTO teams(team_id, name) VALUES (16, 'Argentina');
INSERT INTO teams(team_id, name) VALUES (17, 'Germany');
INSERT INTO teams(team_id, name) VALUES (18, 'Netherlands');
INSERT INTO teams(team_id, name) VALUES (19, 'Costa Rica');
INSERT INTO teams(team_id, name) VALUES (20, 'Chile');
INSERT INTO teams(team_id, name) VALUES (21, 'Nigeria');
INSERT INTO teams(team_id, name) VALUES (22, 'Algeria');
INSERT INTO teams(team_id, name) VALUES (23, 'Greece');
INSERT INTO teams(team_id, name) VALUES (24, 'United States');

INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (1, 2018, 'Final', 1, 2, 4, 2);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (2, 2018, 'Third Place', 3, 4, 2, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (3, 2018, 'Semi-Final', 2, 4, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (4, 2018, 'Semi-Final', 1, 3, 1, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (5, 2018, 'Quarter-Final', 2, 5, 3, 2);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (6, 2018, 'Quarter-Final', 4, 6, 2, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (7, 2018, 'Quarter-Final', 3, 7, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (8, 2018, 'Quarter-Final', 1, 8, 2, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (9, 2018, 'Eighth-Final', 4, 9, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (10, 2018, 'Eighth-Final', 6, 10, 1, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (11, 2018, 'Eighth-Final', 3, 11, 3, 2);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (12, 2018, 'Eighth-Final', 7, 12, 2, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (13, 2018, 'Eighth-Final', 2, 13, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (14, 2018, 'Eighth-Final', 5, 14, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (15, 2018, 'Eighth-Final', 8, 15, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (16, 2018, 'Eighth-Final', 1, 16, 4, 3);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (17, 2014, 'Final', 17, 16, 1, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (18, 2014, 'Third Place', 18, 7, 3, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (19, 2014, 'Semi-Final', 16, 18, 1, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (20, 2014, 'Semi-Final', 17, 7, 7, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (21, 2014, 'Quarter-Final', 18, 19, 1, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (22, 2014, 'Quarter-Final', 16, 3, 1, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (23, 2014, 'Quarter-Final', 7, 9, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (24, 2014, 'Quarter-Final', 17, 1, 1, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (25, 2014, 'Eighth-Final', 7, 20, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (26, 2014, 'Eighth-Final', 9, 8, 2, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (27, 2014, 'Eighth-Final', 1, 21, 2, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (28, 2014, 'Eighth-Final', 17, 22, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (29, 2014, 'Eighth-Final', 18, 12, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (30, 2014, 'Eighth-Final', 19, 23, 2, 1);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (31, 2014, 'Eighth-Final', 16, 10, 1, 0);
INSERT INTO games(game_id, year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES (32, 2014, 'Eighth-Final', 3, 24, 2, 1);

SELECT pg_catalog.setval('teams_team_id_seq', 24, true);
SELECT pg_catalog.setval('games_game_id_seq', 32, true);

GRANT USAGE ON SCHEMA public TO freecodecamp;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO freecodecamp;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO freecodecamp;
