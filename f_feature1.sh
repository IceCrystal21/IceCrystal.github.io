#!/bin/bash
#Feature1: Display option menu to user to clarify sorting options  By Faraan

tput clear

white 12 12 "Welcome to the file sorter!"
sleep 1
white 13 12 "To continue, please answer the following prompts: "
sleep 1
white 14 12 "Select the target folder to perform file sort: "
sleep 1

response=""
files=""

filetypes=()

folder1=""
array1=()

#Selects the folder to perform the sorting inside
while [[ ! ${response,,} =~ ^(y|yes)$ ]]; do
    sleep 1

    folder1=$(powershell.exe -NoProfile -Command "
    Add-Type -AssemblyName System.Windows.Forms

    \$dialog = New-Object System.Windows.Forms.FolderBrowserDialog

    if (\$dialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        \$dialog.SelectedPath
    }
    " | tr -d '\r')

    if [[ -z "$folder1" ]]; then
        red 16 12 "No folder selected. Please try again."
        tput sgr0
        continue
    fi

    cyan 17 12 "Selected folder: ${folder1}"
    tput cup 19 12; read -r -p "Is this correct? [Y/N]: " response

done

white 20 12 "Folder confirmed: ${folder1}"
sleep 1

#Selects the file extentions to sort through
filetypes=($(find "$folder1" -maxdepth 1 -type f | sed -n 's/.*\.//p' | sort -u))

tput cup 21 12; read -r -p "Would you like to automatically sort ALL files? [Y/N]:" sort_type
if [[ ! ${sort_type,,} =~ ^(y|yes)$ ]]; then

    PS3="Select a filetype: "

    while [[ ! ${files,,} =~ ^(y|yes)$ ]]; do

    select filetype in "${filetypes[@]}"; do

        if [[ -n "$filetype" ]]; then
            array1+=("$filetype")
            echo "Added "$filetype""
        fi
        
        read -r -p "Exit selection? [y/n]: " files;
        break
        done
    done
else
    array1=("${filetypes[@]}")
fi