#!/opt/homebrew/bin/bash

# Chaining Commands
echo 123 & echo 546
echo "before" ; echo "after"
ls unknown_directory ; echo "This will run"
ls unknown_another_directory && echo "This will not run"
ls unknown_yet_another_directory || echo "This will run because the previous command failed"
echo "This is successful" || ls unknown_directory # Second command will not run because the first command is successful



# Test Command
# Numeric
echo "Testing numeric conditions"
[ 5 -eq 5 ]; echo $?
[ 5 -ne 5 ]; echo $?
[ 5 -gt 3 ]; echo $?
[ 5 -lt 3 ]; echo $?
[ 5 -ge 5 ]; echo $?
[ 5 -le 3 ]; echo $?

# String
echo "Testing string conditions"
[ "hello" = "hello" ]; echo $?
[ "hello" != "world" ]; echo $?
[ -z "" ]; echo $?
[ -n "not empty" ]; echo $?

# File
echo "Testing file conditions"
touch file1
[ -e file1 ]; echo $?
[ -f file1 ]; echo $?
[ -d file1 ]; echo $?
[ -x file1 ]; echo $?
[ -r file1 ]; echo $?
[ -w file1 ]; echo $?
rm file1

# If Statement
if [ 5 -gt 3 ]; then
    echo "5 is greater than 3"
fi

if [ 5 -gt 3 ]; then
    echo "5 is greater than 3"
elif [ 5 -eq 3 ]; then
    echo "5 is equal to 3"
else
    echo "5 is not greater than 3"
fi

# Nasted If Statements
car="Toyota"
car_type="sedan"
if [ $car_type = "shorts" ]; then
    if [ $car = "Lamborghini" ]; then
        echo "You are the most lucky person"
    else
        echo "You are the more lucky person"
    fi
elif [ $car_type = "sedan" ]; then
    if [ $car = "Toyota" ]; then
        echo "You are the lucky person"
    else
        echo "At least you have a car"
    fi
else
    echo "You are me"
fi

# Combining Conditions, And and Or
age=25
if [ $age -gt 18 ] && [ $age -lt 30 ]; then
    echo "You are a young adult"
fi

if [ $age -lt 18 ] || [ $age -gt 30 ]; then
    echo "You are not a young adult"
fi

# Case Statement
day="Monday"
case "$day" in
    "Monday")
        echo "Start of the week"
        echo "Time to work"
        ;;
    "Friday")
        echo "End of the week"
        ;;
    *)
        echo "Midweek"
        ;;
esac

exit 0