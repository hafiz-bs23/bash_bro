#!/opt/homebrew/bin/bash

# Author: Hafizur Rahman
# Date Created: 2024-06-01
# Last Modified: 2024-06-01

# Description
#  This script the current file into a .tar and move it to home directory

# Usage
# To run this script, use the following command:
# bash backup_script.sh

# Commands
echo "Hello, ${USER^}"
echo "I will now back up your home directory $HOME"

currentdir=$(pwd)
echo "You are running this script from $currentdir"
echo "Therefore, I will save the backup file in $currentdir"

tar -cf $currentdir/my_backup_"$(date +%d-%m-%Y_%H-%M-%S)".tar ~/* 2>/dev/null

echo "Backup completed successfully. The backup file is located at $currentdir"

exit 0