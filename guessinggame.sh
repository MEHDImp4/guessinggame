#!/bin/bash

# Count regular files in the current directory.
count_files() {
    find . -maxdepth 1 -type f -printf '.' | wc -c
}

correct=$(count_files)
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true; do
    read -r -p "Enter your guess: " guess || exit 1

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a non-negative integer."
        continue
    fi

    # Remove leading zeros before comparing.
    while [[ "$guess" == 0?* ]]; do
        guess=${guess#0}
    done

    if [[ "$guess" == "$correct" ]]; then
        echo "Congratulations! You guessed correctly!"
        break
    elif [[ ${#guess} -gt ${#correct} ]] ||
         [[ ${#guess} -eq ${#correct} && "$guess" > "$correct" ]]; then
        echo "Your guess is too high. Try again!"
    else
        echo "Your guess is too low. Try again!"
    fi
done
