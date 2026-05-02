#!/opt/homebrew/bin/bash


read -p "What is your firstname? " firstname
read -p "what is your surname? " surname
read -p "How old are you? " age
PS3="What type of phone you use? "
select phone in "headset" "handheld" "Other"; do
    echo "You have selected: $phone"
    break
done
PS3="What is your department? "
select department in "Finance" "Sales" "Customer Service" "Engineering"; do
    echo "You have selected: $department"
    break
done
echo
read -n 4 -p "What is your extension number? " extension
read -s -n 4 -p "Enter the access code: " access_code
echo "$firstname,$surname,$phone,$department,$age,$extension,$access_code" >> user_info.txt

exit 0