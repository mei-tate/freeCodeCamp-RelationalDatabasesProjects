#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check if an argument was provided.
if [[ -z "$1" ]]; then
    echo "Please provide an element as an argument."
    exit 0
fi

# Query the database.
result=$($PSQL "
    SELECT
        atomic_number,
        name,
        symbol,
        type,
        atomic_mass,
        melting_point_celsius,
        boiling_point_celsius
    FROM elements
    INNER JOIN properties USING (atomic_number)
    INNER JOIN types USING (type_id)
    WHERE
        atomic_number::TEXT = '$1'
        OR symbol = '$1'
        OR LOWER(name) = LOWER('$1')
    LIMIT 1;
")

# Check if the element exists.
if [[ -z "$result" ]]; then
    echo "I could not find that element in the database."
    exit 0
fi

# Extract the element information.
IFS='|' read -r atomic_number name symbol type atomic_mass melting_point boiling_point <<< "$result"

# Display the element information.
echo "The element with atomic number $atomic_number is $name ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point celsius and a boiling point of $boiling_point celsius."