#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

guess_number(){
  echo "Enter your username:"
  read username

  #Check if user with username exist in the database
  user_id="$($PSQL "select user_id from users where username = '$username';" )"

  if [[ -z "$user_id" ]]
  then
    #if no
    #prompt welcome message
    save_user="$($PSQL "insert into users(username) values('$username');")"
    echo "Welcome, $username! It looks like this is your first time here."
  else
    #if yes
    #prompt the user games infos
    user_games="$($PSQL "select count(user_id) from games where user_id = $user_id")"
    best_guess="$($PSQL "select min(guesses) from games where user_id = $user_id")"

    echo "Welcome back, $username! You have played $user_games games, and your best game took $best_guess guesses."
  fi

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

  until [[ $number -eq $secret_number ]]
  do
    if [[ $number -gt $secret_number  ]]
    then
      echo "It's lower than that, guess again:"
    else
      echo "It's higher than that, guess again:"
    fi
    read number

    ((guess++))
  done
  
  save_game="$($PSQL "insert into games(user_id, guesses) values($user_id, $guess)")"
  
  echo "You guessed it in $guess tries. The secret number was $secret_number. Nice job!"
}

guess_number