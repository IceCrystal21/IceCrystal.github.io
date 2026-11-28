#!/bin/bash
#Feature1: Display option menu to user to clarify sorting options  By Faraan

echo "Welcome to the file sorter!"
echo "To continue, please answer the following prompts: "
echo "Select the target folder to perform file sort: "

response=""
filetypes=""
#Selects the folder to perform the sorting inside
while [[ ! ${response,,} =~ ^(y|yes)$ ]]; do

    FOLDER=$(powershell.exe -NoProfile -Command "
    Add-Type -AssemblyName System.Windows.Forms

    \$dialog = New-Object System.Windows.Forms.FolderBrowserDialog

    if (\$dialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        \$dialog.SelectedPath
    }
    " | tr -d '\r')

    if [[ -z "$FOLDER" ]]; then
        echo "No folder selected. Please try again."
        continue
    fi

    echo "Selected folder: ${FOLDER}"
    read -r -p "Is this correct? [Y/N]: " response

done

echo "Folder confirmed: ${FOLDER}"

read -r -p "Please enter the file types to be sorted separated by a comma ex '.txt, .pdf, .sh': " filetypes
IFS=', ' read -r -a array <<< "$filetypes"
echo "${array[@]}"