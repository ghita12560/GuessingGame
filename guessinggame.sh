#!/bin/bash

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

guessing_game() {
    correct_number=$(count_files)

    echo "Guess the number of files in this directory"

    while true
    do
        read -p "Enter your guess: " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]
        then
            echo "Please enter a valid number."
        elif [ "$guess" -lt "$correct_number" ]
        then
            echo "Too low! Try again."
        elif [ "$guess" -gt "$correct_number" ]
        then
            echo "Too high! Try again."
        else
            echo "Congratulations! Correct answer!"
            break
        fi
    done
}

guessing_game
