#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t -c"

guess_number(){
  echo "Enter your username:"
  read username

  #Check if user with username exist in the database
  user_id="$($PSQL "select user_id from users where username = '$username';" )"
  if [[ -z "$user_id" ]]
  then

    echo "Welcome, $username! It looks like this is your first time here."
    save_user="$($PSQL "insert into users(username) values('$username');")"
    user_id="$($PSQL "select user_id from users where username = '$username';" )"
  
  else

    user_games="$($PSQL "select count(games.user_id), min(guesses), username from games inner join users on games.user_id = users.user_id where games.user_id = $user_id group by users.username;")"

    if [[ -z "$user_games" ]]
    then
      echo "Welcome back, $username! You have played 0 games, and your best game took 0 guesses."
    else
      echo "$user_games" | sed 's/ [ | ]/ /g' | while IFS=" " read user_games best_guess username
      do
        echo "Welcome back, $username! You have played $user_games games, and your best game took $best_guess guesses."
      done
    fi
  fi  

  #create secret number
  secret_number=$(( RANDOM % 1000 ))

  #prompt game starting line
  echo "Guess the secret number between 1 and 1000:"
  read number
  
  guess=1

  until [[ $number =~ [0-9]+ ]]
  do
    echo "That is not an integer, guess again:"
    read number
  done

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