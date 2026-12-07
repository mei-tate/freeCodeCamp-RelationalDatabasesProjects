#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
  DB_USER="postgres"
  DB_NAME="worldcuptest"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
  DB_USER="freecodecamp"
  DB_NAME="worldcup"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

psql --username="$DB_USER" --dbname="$DB_NAME" -v ON_ERROR_STOP=1 <<SQL

TRUNCATE TABLE games, teams RESTART IDENTITY;

CREATE TEMP TABLE games_staging (
    year INT,
    round VARCHAR(30),
    winner VARCHAR(30),
    opponent VARCHAR(30),
    winner_goals INT,
    opponent_goals INT
);

\\copy games_staging FROM '${SCRIPT_DIR}/games.csv' WITH (FORMAT CSV, HEADER TRUE);

INSERT INTO teams (name)
SELECT winner FROM games_staging
UNION
SELECT opponent FROM games_staging;

INSERT INTO games (
    year,
    round,
    winner_id,
    opponent_id,
    winner_goals,
    opponent_goals
)
SELECT
    gs.year,
    gs.round,
    winner.team_id,
    opponent.team_id,
    gs.winner_goals,
    gs.opponent_goals
FROM games_staging gs
JOIN teams winner ON gs.winner = winner.name
JOIN teams opponent ON gs.opponent = opponent.name;

SQL
