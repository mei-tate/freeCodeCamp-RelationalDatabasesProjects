#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -q -c"

# Get the username.
echo "Enter your username:"
read USERNAME

# Check whether the username already exists.
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")

if [[ -z $USER_ID ]]
then
  # Create a new user.
  $PSQL "INSERT INTO users(username) VALUES('$USERNAME')"

  # Get the new user's ID.
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")

  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  # Get the username and game statistics.
  USER_STATS=$($PSQL "SELECT username || '|' || COUNT(game_id) || '|' || COALESCE(MIN(number_of_guesses), 0)
    FROM users
    LEFT JOIN games USING(user_id)
    WHERE username = '$USERNAME'
    GROUP BY username")

  IFS='|' read -r DB_USERNAME GAMES_PLAYED BEST_GAME <<< "$USER_STATS"

  echo "Welcome back, $DB_USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Generate a random secret number between 1 and 1000.
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

# Initialize the guess counter.
NUMBER_OF_GUESSES=0

# Ask the user to guess the secret number.
echo "Guess the secret number between 1 and 1000:"
read GUESS

while true
do
  # Check whether the input is an integer.
  if [[ ! $GUESS =~ ^-?[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    read GUESS
    continue
  fi

  # Count valid integer guesses.
  ((NUMBER_OF_GUESSES++))

  # Check whether the guess is correct.
  if (( GUESS == SECRET_NUMBER ))
  then
    break
  elif (( GUESS > SECRET_NUMBER ))
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi

  read GUESS
done

# Save the completed game.
$PSQL "INSERT INTO games(user_id, number_of_guesses) VALUES($USER_ID, $NUMBER_OF_GUESSES)"

# Display the result.
echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
