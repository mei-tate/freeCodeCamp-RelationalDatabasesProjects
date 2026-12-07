# freeCodeCamp Relational Database Projects

This repository contains the five certification projects for freeCodeCamp's Relational Databases Certification.

--- 

## Certification

**Certification:** [Relational Databases Certification](https://www.freecodecamp.org/learn/relational-databases-v9/)

**freeCodeCamp Profile:** [Mei Tate](https://www.freecodecamp.org/meitate)

**Certification Proof:** [View Certificate](https://www.freecodecamp.org/certification/meitate/relational-databases-v9)

**Status:** Complete

---

## Project 1: [Build a Celestial Bodies Database](https://www.freecodecamp.org/learn/relational-databases-v9/lab-celestial-bodies-database/lab-celestial-bodies-database)

> **Project Instructions:** The following are the verbatim instructions provided for the freeCodeCamp Universe Database project. The SQL code and database implementation for this project are available in [`universe.sql`](./project1/universe.sql).

### Instructions

For this project, you need to log in to PostgreSQL with psql to create your database. Do that by entering `psql --username=freecodecamp --dbname=postgres` in the terminal. Make all the tests below pass to complete the project. Be sure to get creative, and have fun!

**Don't forget to connect to your database after you create it** 😄

Here's some ideas for other column and table names: `description`, `has_life`, `is_spherical`, `age_in_millions_of_years`, `planet_types`, `galaxy_types`, `distance_from_earth`.

**Notes:**

If you leave your virtual machine, your database may not be saved. You can make a dump of it by entering `pg_dump -cC --inserts -U freecodecamp universe > universe.sql` in a bash terminal (not the psql one). It will save the commands to rebuild your database in `universe.sql`. The file will be located where the command was entered. If it's anything inside the `project` folder, the file will be saved in the VM. You can rebuild the database by entering `psql -U postgres < universe.sql` in a terminal where the `.sql` file is.

If you are saving your progress on [freeCodeCamp.org](http://freecodecamp.org/), after getting all the tests to pass, follow the instructions above to save a dump of your database. Save the `universe.sql` file in a public repository and submit the URL to it on [freeCodeCamp.org](http://freecodecamp.org/).

### Complete the tasks below

- [x] You should create a database named `universe`
- [x] Be sure to connect to your database with `\c universe`. Then, you should add tables named `galaxy`, `star`, `planet`, and `moon`
- [x] Each table should have a primary key
- [x] Each primary key should automatically increment
- [x] Each table should have a `name` column
- [x] You should use the `INT` data type for at least two columns that are not a primary or foreign key
- [x] You should use the `NUMERIC` data type at least once
- [x] You should use the `TEXT` data type at least once
- [x] You should use the `BOOLEAN` data type on at least two columns
- [x] Each "star" should have a foreign key that references one of the rows in `galaxy`
- [x] Each "planet" should have a foreign key that references one of the rows in `star`
- [x] Each "moon" should have a foreign key that references one of the rows in `planet`
- [x] Your database should have at least five tables
- [x] Each table should have at least three rows
- [x] The `galaxy` and `star` tables should each have at least six rows
- [x] The `planet` table should have at least 12 rows
- [x] The `moon` table should have at least 20 rows
- [x] Each table should have at least three columns
- [x] The `galaxy`, `star`, `planet`, and `moon` tables should each have at least five columns
- [x] At least two columns per table should not accept `NULL` values
- [x] At least one column from each table should be required to be `UNIQUE`
- [x] All columns named `name` should be of type `VARCHAR`
- [x] Each primary key column should follow the naming convention `table_name_id`. For example, the `moon` table should have a primary key column named `moon_id`
- [x] Each foreign key column should have the same name as the column it is referencing

--- 

## Project 2: [Build a World Cup Database](https://www.freecodecamp.org/learn/relational-databases-v9/lab-world-cup-database/lab-world-cup-database)

> **Project Instructions:** The following are the verbatim instructions provided for the freeCodeCamp World Cup Database project. The SQL code and database implementation for this project are available in [`worldcup.sql`](./project2/worldcup.sql), [`insert_data.sh`](./project2/insert_data.sh), and [`queries.sh`](./project2/queries.sh).

### Instructions

Follow the instructions and get all the user stories below to pass to finish the project.

You start with several files, one of them is `games.csv`. It contains a comma-separated list of all games of the final three rounds of the World Cup tournament since 2014; the titles are at the top. It includes the year of each game, the round of the game, the winner, their opponent, and the number of goals each team scored. You need to do three things for this project:

**Part 1: Create the database**

Log into the psql interactive terminal with `psql --username=freecodecamp --dbname=postgres` and create your database structure according to the user stories below.

**Don't forget to connect to the database after you create it.**

**Part 2: Insert the data**

Complete the `insert_data.sh` script to correctly insert all the data from `games.csv` into the database. The file is started for you. Do not modify any of the code you start with. Using the `PSQL` variable defined, you can make database queries like this: `$($PSQL "<query_here>")`. The tests have a 20 second limit, so try to make your script efficient. The less you have to query the database, the faster it will be. You can empty the rows in the tables of your database with `TRUNCATE TABLE games, teams;`

**Part 3: Query the database**

Complete the empty `echo` commands in the `queries.sh` file to produce output that matches the `expected_output.txt` file. The file has some starter code, and the first query is completed for you. Use the `PSQL` variable defined to complete the rest of the queries. Note that you need to have your database filled with the correct data from the script to get the correct results from your queries. Hint: Test your queries in the psql prompt first and then add them to the script file.

**Notes:**

If you leave your virtual machine, your database may not be saved. You can make a dump of it by entering `pg_dump -cC --inserts -U freecodecamp worldcup > worldcup.sql` in a bash terminal (not the psql one). It will save the commands to rebuild your database in `worldcup.sql`. The file will be located where the command was entered. If it's anything inside the `project` folder, the file will be saved in the VM. You can rebuild the database by entering `psql -U postgres < worldcup.sql` in a terminal where the `.sql` file is.

If you are saving your progress on [freeCodeCamp.org](http://freecodecamp.org/), after getting all the tests to pass, follow the instructions above to save a dump of your database. Save the `worldcup.sql` file, as well as the final versions of your `insert_data.sh` and `queries.sh` files, in a public repository and submit the URL to it on [freeCodeCamp.org](http://freecodecamp.org/).

### Complete the tasks below

- [x] You should create a database named `worldcup`
- [x] You should **connect to your worldcup database** and then create `teams` and `games` tables
- [x] Your `teams` table should have a `team_id` column that is a type of `SERIAL` and is the primary key, and a `name` column that has to be `UNIQUE`
- [x] Your `games` table should have a `game_id` column that is a type of `SERIAL` and is the primary key, a `year` column of type `INT`, and a `round` column of type `VARCHAR`
- [x] Your `games` table should have `winner_id` and `opponent_id` foreign key columns that each reference `team_id` from the `teams` table
- [x] Your `games` table should have `winner_goals` and `opponent_goals` columns that are type `INT`
- [x] All of your columns should have the `NOT NULL` constraint
- [x] Your two script (`.sh`) files should have executable permissions. Other tests involving these two files will fail until permissions are correct. When these permissions are enabled, the tests will take significantly longer to run
- [x] When you run your `insert_data.sh` script, it should add each unique team to the `teams` table. There should be 24 rows
- [x] When you run your `insert_data.sh` script, it should insert a row for each line in the `games.csv` file (other than the top line of the file). There should be 32 rows. Each row should have every column filled in with the appropriate info. Make sure to add the correct IDs from the teams table (you cannot hard-code the values)
- [x] You should correctly complete the queries in the `queries.sh` file. Fill in each empty `echo` command to get the output of what is suggested with the command above it. Only use a single line like the first query. The output should match what is in the `expected_output.txt` file **exactly**, take note of the number of decimal places in some of the query results.

--- 

## Project 3: [Build a Salon Appointment Scheduler](https://www.freecodecamp.org/learn/relational-databases-v9/lab-salon-appointment-scheduler/lab-salon-appointment-scheduler)

> **Project Instructions:** The following are the verbatim instructions provided for the freeCodeCamp Salon Appointment Scheduler project. The SQL code and database implementation for this project are available in [`salon.sql`](./project3/salon.sql) and [`salon.sh`](./project3/salon.sh).

### Instructions

Follow the instructions and get all the user stories below to pass to finish the project.

Create your database by logging in to psql with `psql --username=freecodecamp --dbname=postgres`. You can query the database in your script with `psql --username=freecodecamp --dbname=salon -c "SQL QUERY HERE"`, add more flags if you need to. Be sure to get creative, and have fun!

**Don't forget to connect to your database to add tables after you create it** 😄

**Hints:**

- Your script needs to finish running after doing any of the tasks described below or the tests won't pass
- The tests check the script output so don't use `clear` or other commands which might erase it
- See `examples.txt` for example output of a passing script
- The tests may add data to your database, feel free to delete it

**Notes:**

If you leave your virtual machine, your database may not be saved. You can make a dump of it by entering `pg_dump -cC --inserts -U freecodecamp salon > salon.sql` in a bash terminal (not the psql one). It will save the commands to rebuild your database in `salon.sql`. The file will be located where the command was entered. If it's anything inside the `project` folder, the file will be saved in the VM. You can rebuild the database by entering `psql -U postgres < salon.sql` in a terminal where the `.sql` file is.

If you are saving your progress on [freeCodeCamp.org](http://freecodecamp.org/), after getting all the tests to pass, follow the instructions above to save a dump of your database. Save the `salon.sql` file, as well as the final version of your `salon.sh` file, in a public repository and submit the URL to it on [freeCodeCamp.org](http://freecodecamp.org/).

### Complete the tasks below

- [x] You should create a database named `salon`
- [x] You should connect to your database, then create tables named `customers`, `appointments`, and `services`
- [x] Each table should have a primary key column that automatically increments
- [x] Each primary key column should follow the naming convention, `table_name_id`. For example, the `customers` table should have a `customer_id` key. Note that there's no `s` at the end of `customer`
- [x] Your `appointments` table should have a `customer_id` foreign key that references the `customer_id` column from the `customers` table
- [x] Your `appointments` table should have a `service_id` foreign key that references the `service_id` column from the `services` table
- [x] Your `customers` table should have `phone` that is a `VARCHAR` and must be unique
- [x] Your `customers` and `services` tables should have a `name` column
- [x] Your `appointments` table should have a `time` column that is a `VARCHAR`
- [x] You should have at least three rows in your `services` table for the different services you offer, one with a `service_id` of `1`
- [x] You should create a script file named `salon.sh` in the `project3` folder
- [x] Your script file should have a "shebang" that uses bash when the file is executed (use `#! /bin/bash`)
- [x] Your script file should have executable permissions
- [x] You should not use the `clear` command in your script
- [x] You should display a numbered list of the services you offer before the first prompt for input, each with the format `#) <service>`. For example, `1) cut`, where `1` is the `service_id`
- [x] If you pick a service that doesn't exist, you should be shown the same list of services again
- [x] Your script should prompt users to enter a `service_id`, phone number, a name if they aren't already a customer, and a time. You should use `read` to read these inputs into variables named `SERVICE_ID_SELECTED`, `CUSTOMER_PHONE`, `CUSTOMER_NAME`, and `SERVICE_TIME`
- [x] If a phone number entered doesn't exist, you should get the customer's name and enter it, and the phone number, into the `customers` table
- [x] You can create a row in the `appointments` table by running your script and entering `1`, `555-555-5555`, `Fabio`, `10:30` at each request for input if that phone number isn't in the `customers` table. The row should have the `customer_id` for that customer, and the `service_id` for the service entered
- [x] You can create another row in the `appointments` table by running your script and entering `2`, `555-555-5555`, `11am` at each request for input if that phone number is already in the `customers` table. The row should have the `customer_id` for that customer, and the `service_id` for the service entered
- [x] After an appointment is successfully added, you should output the message `I have put you down for a <service> at <time>, <name>.` For example, if the user chooses `cut` as the service, `10:30` is entered for the time, and their name is `Fabio` in the database the output would be `I have put you down for a cut at 10:30, Fabio.` Make sure your script finishes running after completing any of the tasks above, or else the tests won't pass.

--- 

## Project 4: [Build a Periodic Table Database](https://www.freecodecamp.org/learn/relational-databases-v9/lab-periodic-table-database/lab-periodic-table-database)

> **Project Instructions:** The following are the instructions provided for the freeCodeCamp Periodic Table Database project. The database dump and Bash script for this project are available in [`periodic_table.sql`](./project4/periodic_table.sql) and [`element.sh`](./project4/element.sh).

### Instructions

You are started with a `periodic_table` database that has information about some chemical elements. You can connect to it by entering `psql --username=freecodecamp --dbname=periodic_table` in the terminal. You may want to get a little familiar with the existing tables, columns, and rows. Read the instructions below and complete user stories to finish the project. Certain tests may not pass until other user stories are complete. Good luck!

**Part 1: Fix the database**

There are some mistakes in the database that need to be fixed or changed. See the user stories below for what to change.

**Part 2: Create your git repository**

You need to make a small bash program. The code needs to be version controlled with `git`, so you will need to turn the suggested folder into a git repository.

**Part 3: Create the script**

Lastly, you need to make a script that accepts an argument in the form of an `atomic number`, `symbol`, or `name` of an element and outputs some information about the given element. In your script, you can create a PSQL variable for querying the database like this: `PSQL="psql --username=freecodecamp --dbname=<database_name> -t --no-align -c"`, add more flags if you need to.

**Notes:**

If you leave your virtual machine, your database may not be saved. You can make a dump of it by entering `pg_dump -cC --inserts -U freecodecamp periodic_table > periodic_table.sql` in a bash terminal (not the psql one). It will save the commands to rebuild the database in `periodic_table.sql`. The file will be located where the command was entered. If it's anything inside the `project` folder, the file will be saved in the VM. You can rebuild the database by entering `psql -U postgres < periodic_table.sql` in a terminal where the `.sql` file is.

If you are saving your progress on [freeCodeCamp.org](http://freecodecamp.org/), after getting all the tests to pass, follow the instructions above to save a dump of your database. Save the `periodic_table.sql` file, as well as the final version of your `element.sh` file, in a public repository and submit the URL to it on [freeCodeCamp.org](http://freecodecamp.org/).

### Complete the tasks below

- [x] You should rename the `weight` column to `atomic_mass`
- [x] You should rename the `melting_point` column to `melting_point_celsius` and the `boiling_point` column to `boiling_point_celsius`
- [x] Your `melting_point_celsius` and `boiling_point_celsius` columns should not accept null values
- [x] You should add the `UNIQUE` constraint to the `symbol` and `name` columns from the `elements` table
- [x] Your `symbol` and `name` columns should have the `NOT NULL` constraint
- [x] You should set the `atomic_number` column from the `properties` table as a foreign key that references the column of the same name in the `elements` table
- [x] You should create a `types` table that will store the three types of elements
- [x] Your `types` table should have a `type_id` column that is an integer and the primary key
- [x] Your `types` table should have a `type` column that's a `VARCHAR` and cannot be `null`. It will store the different types from the `type` column in the `properties` table
- [x] You should add three rows to your `types` table whose values are the three different types from the `properties` table
- [x] Your `properties` table should have a `type_id` foreign key column that references the `type_id` column from the `types` table. It should be an `INT` with the `NOT NULL` constraint
- [x] Each row in your `properties` table should have a `type_id` value that links to the correct type from the `types` table
- [x] You should capitalize the first letter of all the `symbol` values in the `elements` table. Be careful to only capitalize the letter and not change any others
- [x] You should remove all the trailing zeros after the decimals from each row of the `atomic_mass` column. You may need to adjust a data type to `DECIMAL` for this. The final values they should be are in the `atomic_mass.txt` file
- [x] You should add the element with atomic number `9` to your database. Its name is `Fluorine`, symbol is `F`, mass is `18.998`, melting point is `-220`, boiling point is `-188.1`, and it's a `nonmetal`
- [x] You should add the element with atomic number `10` to your database. Its name is `Neon`, symbol is `Ne`, mass is `20.18`, melting point is `-248.6`, boiling point is `-246.1`, and it's a `nonmetal`
- [x] You should create a `periodic_table` folder in the `project` folder and turn it into a git repository with `git init`
- [x] Your repository should have a `main` branch with all your commits
- [x] Your `periodic_table` repo should have at least five commits
- [x] You should create an `element.sh` file in your repo folder for the program I want you to make
- [x] Your script (`.sh`) file should have executable permissions
- [x] If you run `./element.sh`, it should output only `Please provide an element as an argument.` and finish running.
- [x] If you run `./element.sh 1`, `./element.sh H`, or `./element.sh Hydrogen`, it should output only `The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.`
- [x] If you run `./element.sh` script with another element as input, you should get the same output but with information associated with the given element.
- [x] If the argument input to your `element.sh` script doesn't exist as an `atomic_number`, `symbol`, or `name` in the database, the only output should be `I could not find that element in the database.`
- [x] The message for the first commit in your repo should be `Initial commit`
- [x] The rest of the commit messages should start with `fix:`, `feat:`, `refactor:`, `chore:`, or `test:`
- [x] You should delete the non existent element, whose `atomic_number` is `1000`, from the two tables
- [x] Your `properties` table should not have a `type` column
- [x] You should finish your project while on the `main` branch. Your working tree should be clean and you should not have any uncommitted changes

---

## Project 5: [Build a Number Guessing Game](https://www.freecodecamp.org/learn/relational-databases-v9/build-a-number-guessing-game/build-a-number-guessing-game)

> **Project Instructions:** The following are the instructions provided for the freeCodeCamp Number Guessing Game project. The database dump and Bash script for this project are available in [`number_guess.sql`](./project5/number_guess.sql) and [`number_guess.sh`](./project5/number_guess.sh).

### Instructions

To complete this project, you need to write a script that generates a random number between 1 and 1000 for users to guess. Create a `number_guess` database to hold the information suggested in the user stories. Connect to the interactive psql shell with `psql --username=freecodecamp --dbname=postgres` to create the database. In your script, you can create a `PSQL` variable for querying the database like this: `PSQL="psql --username=freecodecamp --dbname=<database_name> -t --no-align -c"`. Your script should only ask for input from the user to get the username and to take guesses. Your script should output exactly what is described in the user stories below, and nothing extra. The tests will add users to your database when the script has that ability, feel free to delete those. Some script related user stories may not pass until the script is completely working. Don't forget to commit your work frequently.

**Notes:**

If you leave your virtual machine, your database may not be saved. You can make a dump of it by entering `pg_dump -cC --inserts -U freecodecamp number_guess > number_guess.sql` in a bash terminal (not the psql one). It will save the commands to rebuild your database in `number_guess.sql`. The file will be located where the command was entered. If it's anything inside the `project` folder, the file will be saved in the VM. You can rebuild the database by entering `psql -U postgres < number_guess.sql` in a terminal where the `.sql` file is.

If you are saving your progress on [freeCodeCamp.org](http://freecodecamp.org/), after getting all the tests to pass, follow the instructions above to save a dump of your database. Save the `number_guess.sql` file, as well as the final version of your `number_guess.sh` file, in a public repository and submit the URL to it on [freeCodeCamp.org](http://freecodecamp.org/).

### Complete the tasks below

- [x] Create a `number_guessing_game` folder in the `project` folder for your program
- [x] Create `number_guess.sh` in your `number_guessing_game` folder and give it executable permissions
- [x] Your script should have a shebang at the top of the file that uses `#!/bin/bash`
- [x] Turn the `number_guessing_game` folder into a git repository
- [x] Your git repository should have at least five commits
- [x] Your script should randomly generate a number that users have to guess
- [x] When you run your script, you should prompt the user for a username with `Enter your username:`, and take a username as input. Your database should allow usernames that are 22 characters
- [x] If that username has been used before, it should print `Welcome back, <username>! You have played <games_played> games, and your best game took <best_game> guesses.`, with `<username>` being a users name from the database, `<games_played>` being the total number of games that user has played, and `<best_game>` being the fewest number of guesses it took that user to win the game
- [x] If the username has not been used before, you should print `Welcome, <username>! It looks like this is your first time here.`
- [x] The next line printed should be `Guess the secret number between 1 and 1000:` and input from the user should be read
- [x] Until they guess the secret number, it should print `It's lower than that, guess again:` if the previous input was higher than the secret number, and `It's higher than that, guess again:` if the previous input was lower than the secret number. Asking for input each time until they input the secret number.
- [x] If anything other than an integer is input as a guess, it should print `That is not an integer, guess again:`
- [x] When the secret number is guessed, your script should print `You guessed it in <number_of_guesses> tries. The secret number was <secret_number>. Nice job!` and finish running
- [x] The message for the first commit should be `Initial commit`
- [x] The rest of the commit messages should start with `fix:`, `feat:`, `refactor:`, `chore:`, or `test:`
- [x] You should finish your project while on the `main` branch, your working tree should be clean, and you should not have any uncommitted changes
