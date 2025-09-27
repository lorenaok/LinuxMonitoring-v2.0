#!/bin/bash

current_date=$(date +"%d%m%y")
log_file="log_$current_date.log"

generate_name() {
    local chars=$1
    local min_length=4
    local length=$(( RANDOM % (7 - min_length + 1) + min_length ))
    local name=""

    for (( i=0; i<${#chars}; i++ )); do
        name+=${chars:$i:1}
    done

    while [ ${#name} -lt $length ]; do
        random_char=${chars:$(( RANDOM % ${#chars} )):1}
        name+=$random_char
    done

    echo "$name"
}

afterdot="${char#*.}"
lengths=${#afterdot}
if [[ $lengths -gt 3 ]]; then
    echo "nope"
    exit 1
fi

min_len=4
date_str=$(date +%d%m%y)
num_dirs=$2
num_files=$4
base_dir=$1
file_size_param=$6
file_size=${file_size_param%kb}

for ((d=1; d<=$num_dirs; d++)); do
    name_part=$(generate_name "$3" $min_len)
    dir_name="${base_dir}${name_part}_$date_str"
    sudo mkdir -p "$dir_name"
    echo "Создана папка: $dir_name"

    char="$5"
    beforedot="${char%.*}"
    afterdot="${char#*.}"

    for ((f=1; f<=$num_files; f++)); do
    file_name_part=$(generate_name "$beforedot" "$min_len")
    file_name="${file_name_part}_${date_str}.${afterdot}"
    full_file_path="${dir_name}/${file_name}"

    if ! sudo touch "$full_file_path"; then
        echo "Ошибка создания файла: $full_file_path" >&2
        continue
    fi

        if dd if=/dev/zero of="$full_file_path" bs=1K count="$file_size" status=none 2>/dev/null; then
            actual_file_size=$(du -h "$full_file_path" | cut -f1)
            creation_date=$(stat -c %y "$full_file_path" | cut -d' ' -f1)
            echo "$full_file_path $creation_date $actual_file_size"
            echo "$full_file_path $creation_date $actual_file_size" | sudo tee -a "$log_file"
        else
            echo "Ошибка заполнения файла: $full_file_path" >&2
            sudo rm -f "$full_file_path"
        fi
    done
done

