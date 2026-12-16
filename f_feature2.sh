#Feature2: Based on selected options, search folder for specified file type(s) and move into sub folder By Faraan

array=(${@})

for file in *; do 
    for extention in "${array[@]}"; do
        if [[ -f "$file" &&  "$file" == *."$extention" ]]; then
            mv "$file" "./$extention/"
            fi

        done
    done

magenta 30 30 "Done!"