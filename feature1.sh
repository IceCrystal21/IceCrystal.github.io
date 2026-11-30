#!/bin/bash
#Feature1: Display option menu to user to clarify sorting options  By Faraan

tput clear

tput cup 12 12; echo "Welcome to the file sorter!"
sleep 1
tput cup 13 12; echo "To continue, please answer the following prompts: "
sleep 1
tput cup 16 12; echo "Select the target folder to perform file sort: "
sleep 1

response=""
files=""

filetypes=""
export folder=""
export array=""
#Selects the folder to perform the sorting inside
while [[ ! ${response,,} =~ ^(y|yes)$ ]]; do
    sleep 1

    folder=$(powershell.exe -NoProfile -Command "
    Add-Type -AssemblyName System.Windows.Forms

    \$dialog = New-Object System.Windows.Forms.FolderBrowserDialog

    if (\$dialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        \$dialog.SelectedPath
    }
    " | tr -d '\r')

    if [[ -z "$folder" ]]; then
        tput cup 17 12 && tput setaf 1; echo "No folder selected. Please try again."
        tput sgr0
        continue
    fi

    tput cup 18 12 && tput setaf 6; echo "Selected folder: ${folder}"
    tput sgr0
    tput cup 19 12; read -r -p "Is this correct? [Y/N]: " response

done


while [[ ! ${files,,} =~ ^(y|yes)$ ]]; do

tput cup 20 12; echo "Folder confirmed: ${folder}"
sleep 1
tput cup 21 12; read -r -p "Please enter the file types to be sorted separated by a comma ex '.txt, .pdf, .sh': " filetypes
IFS=', ' read -r -a array <<< "$filetypes"

tput cup 23 12 && tput setaf 6; echo "Files to sort: ${array[@]}"
tput sgr0
tput cup 24 12; read -r -p "Is this correct? [Y/N]: " files
done