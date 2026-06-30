#!/bin/bash
clear

# 1. Define the automatic color functions

say_yellow() {
    echo -e "\e[1;93m$1\e[0m"
}

say_blue() {
    echo -e "\e[1;94m$1\e[0m"
}

say_yellowbn() {
    echo -e "\e[93m$1\e[0m"
}

say_bluebn() {
    echo -e "\e[94m$1\e[0m"
}

say_green() {
    echo -e "\e[1;92m$1\e[0m"
}

say_red() {
    echo -e "\e[1;91m$1\e[0m"
}

say_redbn() {
    echo -e "\e[91m$1\e[0m"
}

say_greenbn() {
    echo -e "\e[92m$1\e[0m"
}

say_green "--- ADB AUTOMATED ACTIONS ---"

echo "1) Check for devices"
echo "2) Push file"
echo "3) Quit"

read -n 1 -p "Press a number: " choice
echo "" # Clean blank line

if [ "$choice" == "1" ]; then
    say_green "Checking for devices."
    sleep 0.2
    adb devices
elif [ "$choice" == "2" ]; then
    say_greenbn "Preparing......"
    sleep 0.1
    read -e -p "Drag file here or enter filepath: " filepath
    filepath=$(echo "$filepath" | tr -d "'\"")
    
    if [ ! -f "$filepath" ]; then
        say_red "ERROR: The file '$filepath' does not exist!"
        exit 1
    else
        say_yellow "Pushing.."
        sleep 1
        adb push "$filepath" "/sdcard/download/"
    
    if [ $? -eq 0 ]; then
        say_green "SUCCESS: File transferred completely!"
    else   
        say_red "ERROR: Transfer failed."
    fi
fi

elif [ "$choice" == "3" ]; then
    say_greenbn "Preparing..."
    sleep 0.1
    read -e -p "Drag file here or enter filepath: " sideload
    sideload=$(echo "$sideload" | tr -d "'\"")

    if [ ! -f "$sideload" ]; then
        say_red "ERROR: The file '$sideload' does not exist!"
        exit 1
    else
        say_yellow "Sideloading.."
        sleep 1
        adb install "$sideload"
        read -p "Press enter to continue..."
    
    if [ $? -eq 0 ]; then
        say_green "SUCCESS: Sideload complete!"
    else
        say_red "ERROR: Sideload failed."
    fi
fi

elif [ "$choice" == "4" ]; then
    say_yellow "Fetching..."
    sleep 0.2
    say_green "Please wait..."
    sleep 0.5
else
    say_red "Invalid choice!"
fi

