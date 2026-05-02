#!/opt/homebrew/bin/bash

# While loop
read -p "Enter a number: " num
while [ $num -gt 10 ]; do
    echo "The number is now: $num"
    num=$((num - 1))
done

# getopts
while getopts "a:s:" opt; do
    case $opt in
        a)
            echo "Option -a with argument: $OPTARG"
            ;;
        s)
            echo "Option -s with argument: $OPTARG"
            ;;
        *)
            echo "Invalid option: -$OPTARG" >&2
            ;;
    esac
done

# read while
while read  line; do
    echo "Read line: $line"
done < "$1"
