#!/opt/homebrew/bin/bash
# Iterate over each path in the current directory and print it
ls | while read -r file; do
    case $file in
        *.jpg|*.png|*.jpeg)
            if [ ! -d "images" ]; then
                mkdir images
            fi
            echo "Moving $file to images/"
            mv "$file" images/
            ;;
        *.doc|*.docx|*.pdf|*.txt)
            if [ ! -d "documents" ]; then
                mkdir documents
            fi
            echo "Moving $file to documents/"
            mv "$file" documents/
            ;;
        *.xls|*.xlsx|*.csv)
            if [ ! -d "spreadsheets" ]; then
                mkdir spreadsheets
            fi
            echo "Moving $file to spreadsheets/"
            mv "$file" spreadsheets/
            ;;
        *.sh)
            if [ ! -d "scripts" ]; then
                mkdir scripts
            fi
            echo "Moving $file to scripts/"
            mv "$file" scripts/
            ;;
        *.zip|*.tar|*.gz)
            if [ ! -d "archives" ]; then
                mkdir archives
            fi
            echo "Moving $file to archives/"
            mv "$file" archives/
            ;;
        *)
            echo "Other file: $file"
            ;;
    esac
done
