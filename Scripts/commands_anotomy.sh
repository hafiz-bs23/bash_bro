#!/opt/homebrew/bin/bash

# Quoting
echo jon & snow
echo jon\& snow
echo path C:\User\hafiz\images
echo path 'C:\User\hafiz\images'
echo path 'C:\User\$USER\images'
echo path "C:\User\\$USER\images"

name="jon snow"
out="output.txt"
echo $name > $out
echo "The name is " < $out