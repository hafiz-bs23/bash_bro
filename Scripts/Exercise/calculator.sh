#!/opt/homebrew/bin/bash

echo $(( ${2:-0} $1 ${3:-0} )) # :-0 means if nothing is passed, use 0 as default value. The syntax is ${parameter:-word} where parameter is the variable and word is the default value if parameter is unset or null.
# Grab all and calculate all together.
echo "The result of the calculation is: $(( $@ ))"

exit 0