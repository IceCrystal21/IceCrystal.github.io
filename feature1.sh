#Create sub folders to deposit sorted file(s) into By Serenity Singh

FOLDER="$1"
EXTENSIONS="$2"

cd "$FOLDER"

for extension in "${EXTENSIONS[@]}"; do
    mkdir "$extension"
done
