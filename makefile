README.md: guessinggame.sh
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "This makefile was run on: $$(date)" >> README.md
	echo "" >> README.md
	echo "The number of lines in guessinggame.sh is: $$(wc -l < guessinggame.sh)" >> README.md
clean:
	rm README.md
