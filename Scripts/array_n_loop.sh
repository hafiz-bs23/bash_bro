#!/opt/homebrew/bin/bash

# Normal Array
numbers=(1 2 3 4 5)
echo "$numbers"
echo "Third value: ${numbers[2]}"
echo "All values:" "${numbers[@]}"
echo "Length of array: ${#numbers[@]}"
echo "Last equal slice:" "${numbers[@]:2:3}"

numbers+=(100)
unset numbers[1]
echo "The Indexes of the array:" "${!numbers[@]}"
numbers[0]=10
echo "Updated array:" "${numbers[@]}"

# Readarray
readarray -t lines < "$1"
echo "Items in the array:" "${lines[@]}"

# Array with for loop
readarray -t days < "$1"
for day in "${days[@]}"; do
    echo "Got the day: $day"
done