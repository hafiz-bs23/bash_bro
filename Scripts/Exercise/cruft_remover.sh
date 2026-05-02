#!/opt/homebrew/bin/bash
read -p "Name the folder you want to perform cleanup: " folder
read -p "How many inactive days to consider for cleanup? " days

readarray -t files_to_delete < <(find "$folder" -type f -mtime "$days" -print)

echo "The following files will be deleted:" "${files_to_delete[@]}"

for file in "${files_to_delete[@]}"; do
    read -p "Deleting? $file [y/n]" confirm
    if [ $confirm = "y" ]; then
        echo "Deleting $file"
        rm -i "$file"
    fi
done