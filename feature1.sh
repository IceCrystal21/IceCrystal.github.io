#Create sub folders to deposit sorted file(s) into By Serenity Singh

folder2="$1"
array2=("${@:2}")

cd "$folder2" || exit 1

for extension in "${array2[@]}"; do
    mkdir -p "$extension"
done
