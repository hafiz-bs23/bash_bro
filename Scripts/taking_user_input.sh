#!/opt/homebrew/bin/bash

echo "You are: $1"
echo "Your home directory is: $2"
echo "Your fav color is: $3"

# Special parameter
echo "You have provided $# arguments"
echo "We are currently running the script: $0"
IFS=","
echo "All the arguments you have provided are: $@"
echo "We can also access the arguments: $*"

# User input with read
echo "Enter your name, surname and age: "
read user_name user_age
echo "Your name is: $user_name"
echo "Your age is: $user_age"

# Prompting user input with a message
read -p "Enter your village: " village
echo "You are from: $village"
read -t 5 -p "Memory teaser: What is the capital of France? " capital
if [ -z "$capital" ]; then
    echo "Time's up! You didn't answer the question."
else
    echo "Your answer is: $capital"
fi
read -s -p "Tell me a secret: " secret
echo -e "\nYour secret is: $secret"
read -n 5 -p "Enter a 5-character code: " code
echo -e "\nYour code is: $code"

# Select command
PS3="Please select a day of the week: "
select today in "Monday" "Tuesday" "Wednesday" "Thursday" "Friday"; do
    echo "You have selected: $today"
    break
done

exit 0