#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=<database_name> -t --no-align -c"

guess_number(){
  echo "Enter your username:"
  read username

  #Check if user with useerename exist in the database

  #if yes
  #prompt the user games infos

  #if no
  #prompt welcome message

  #create secret number
  secret_number=$(( RANDOM % 1000))

  #prompt game starting line
  echo "Guess the secret number between 1 and 1000:"
  read number
  
  guess=1

  until [[ $number =~ [0-9]+ ]]
  do
      echo "That is not an integer, guess again:"
      read number
      ((guess++))
      echo $guess
  done

  echo $secret_number

  echo $number

  until [[ $number -eq $secret_number ]]
  do
    if [[ $number -gt $secret_number  ]]
    then
      echo "It's lower than that, guess again:"
    else
      echo "It's higher than that, guess again:"
    fi
    read number
    echo $secret_number
    ((guess++))
  done
  
  echo "Congratulations !!"


}

guess_number