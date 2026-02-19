#!/bin/bash
# File: guessinggame.sh

function count_files {
	local count=$(ls -1 | wc -l) # 'ls -1' makes the output one entry per line
	echo $count
}

file_count=$(count_files)

echo "Welcome to the Guessing Game!"
echo "Guess how many files are in the current directory!"

while true
do
	echo "Enter your guess:"
	read guess
	if [[ ! $guess =~ ^[0-9]+$ ]] # for validation
	then
		echo "That's not a positive number! Try again."
		continue # skips this loop and start over
	fi

	if [[ $guess -lt $file_count ]]
	then
		echo "Too low buddy. Guess again."
	elif [[ $guess -gt $file_count ]]
	then
		echo "Too high buddy. Guess again."
	else
		echo "Wow, you found it. Congratulations!"
		break # breaking the loop and end the program
	fi
done
