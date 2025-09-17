#!/bin/bash


PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"
INPUT=$1

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."

else
  # if input is not a number
  if [[ ! $INPUT =~ ^[0-9]+$ ]]
  then
    # if input is longer than two letter
    LENG=$(echo -n "$INPUT" | wc -m)
    if [[ $LENG -gt 2 ]]
    then
      # get data by name
      DATA=$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING (type_id) WHERE name='$INPUT'")
      if [[ -z $DATA ]]
      then
        echo "I could not find that element in the database."
      else
        echo "$DATA" | while read BAR BAR NUMB BAR SYMB BAR NAME BAR WEIG BAR MELT BAR BOIL BAR TYPE
        do
          echo "The element with atomic number $NUMB is $NAME ($SYMB). It's a $TYPE, with a mass of $WEIG amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
        done
      fi
    else
      # get data by atomic symbol
      DATA=$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING (type_id) WHERE symbol='$INPUT'")
      if [[ -z $DATA ]]
      then
        echo "I could not find that element in the database."
      else
        echo "$DATA" | while read BAR BAR NUMB BAR SYMB BAR NAME BAR WEIG BAR MELT BAR BOIL BAR TYPE
        do
          echo "The element with atomic number $NUMB is $NAME ($SYMB). It's a $TYPE, with a mass of $WEIG amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
        done
      fi
    fi

  else
    # get data by atomic number
    DATA=$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING (type_id) WHERE atomic_number=$INPUT")
    if [[ -z $DATA ]]
    then
      echo "I could not find that element in the database."
    else
      echo "$DATA" | while read BAR BAR NUMB BAR SYMB BAR NAME BAR WEIG BAR MELT BAR BOIL BAR TYPE
      do
        echo "The element with atomic number $NUMB is $NAME ($SYMB). It's a $TYPE, with a mass of $WEIG amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
      done
    fi
  fi
fi