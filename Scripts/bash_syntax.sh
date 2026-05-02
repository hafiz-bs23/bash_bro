#!/opt/homebrew/bin/bash


student_name="Hafizur Rahman"
echo "$student_name"
echo "Hello ${student_name}, welcome to the bash scripting course."
echo "You all Upper case name is: ${student_name^^} and only first letter lower case is: ${student_name,}"
echo "The length of the student name is: ${#student_name}"
echo "First three characters of the student name is: ${student_name:0:3}"

# Some Bourne shell variables
echo "The current user is: $USER"
echo "The current working directory is: $PWD"
echo "The home directory is: $HOME"
echo "The hostname is: $HOSTNAME"
echo "The computer architecture is: $HOSTTYPE"

# Some bash shell variables

# Command Substitution
time_now=$(date +"%Y-%m-%d %H:%M:%S")
echo "The current date and time is: $time_now"

# Arithmetic Expansion whole number
num1=10
num2=20
echo "Sum $((num1 + num2)), Difference $((num1 - num2)), Product $((num1 * num2)), Quotient $((num2 / num1)), Remainder $((num2 % num1))"

#Aerithmetic Expansion floating point number
num3=10.5
num4=20.5
echo "Sum $(echo "$num3 + $num4" | bc), Difference $(echo "$num3 - $num4" | bc), Product $(echo "$num3 * $num4" | bc), Division  $(echo "scale=2; $num4 / $num3" | bc), Quotient $(echo "$num4 / $num3" | bc)"

# Tilda Expansion
echo "The home directory is: ~ or $HOME"
echo "The current directory is $PWD or ~+"
echo "The previous directory is $OLDPWD or ~-"

# Brace Expansion
echo {a,19,z,barry,42}
echo {jan,feb,mar,apr,may,jun,jul,aug,sep,oct,nov,dec}
echo {0..9}
echo {a..z}
echo {100..1..5}
echo roll{01..10}
echo month{01..5}/day{01..3}.txt

exit 0
