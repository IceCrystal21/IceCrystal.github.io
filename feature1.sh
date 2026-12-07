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

filetypes=(.txt .pdf .docx .doc .rtf .odt .md .html .css .js .jsx .ts .tsx .json .xml .csv .xlsx .pptx .zip .rar .7z .exe .msi .sh .bat .py .java .cpp .c .cs .php .sql .db .sqlite .png .jpg .jpeg .gif .svg .webp .mp3 .wav .mp4 .mkv .mov .iso .log)

folder=""
array=""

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

#Selects the file extentions to sort through

tput cup 20 12; echo "Folder confirmed: ${folder}"
sleep 1

PS3="Select a filetype: "

while [[ ! ${files,,} =~ ^(y|yes)$ ]]; do

select filetype in "${filetypes[@]}"; do

    if [[ -n "$filetype" ]]; then
        array+=("$filetype")
        echo "Added "$filetype""
    fi
    
    read -r -p "Exit selection? [y/n]: " files;
    break
    done
done