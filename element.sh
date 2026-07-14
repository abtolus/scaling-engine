#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"

DISPLAY() {
  PROPERTIES=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE $1")
  if [[ -z $PROPERTIES ]]
  then
    echo "I could not find that element in the database."
  else
    echo "$PROPERTIES" | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE
    do
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    done
  fi
}
# if no arguments
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
  # if input is atomic number
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    DISPLAY "atomic_number = $1"
  # if input is symbol
  elif [[ "$1" =~ ^[a-zA-Z]{1,2}$ ]]
  then
    DISPLAY "symbol = '$1'"
  # if input is name
  else
    DISPLAY "name = '$1'"
  fi
fi
