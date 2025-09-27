#!/bin/bash

start_time=$(date +"%Y-%m-%d %H:%M:%S")
start_seconds=$(date +%s)

letters=$1
file_pattern=$2
file_size_param=$3

current_date=$(date +"%d%m%y")
log_file="log_02_$current_date.log"
file_size=${file_size_param%mb}

generate_name() {
    local chars=$1
    local min_length=5
    local length=$(( RANDOM % 3 + min_length ))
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

check_disk_space() {
    local required_space_gb=1
    local available_space_kb=$(df -k --output=avail / | tail -1)
    local available_space_gb=$((available_space_kb / 1024 / 1024))
    
    if [ "$available_space_gb" -lt "$required_space_gb" ]; then
        echo "Достигнут минимальный порог: осталось ${available_space_kb}KБ свободного места"
        return 1
    fi
    return 0
}
while check_disk_space; do
    folder_name=$(generate_name "$letters")
    full_folder_name="${folder_name}_${current_date}"
    
    possible_paths=("/opt" "/tmp" "/var/tmp")
    random_index=$(( RANDOM % ${#possible_paths[@]} ))
    target_path="${possible_paths[$random_index]}"
    full_path="${target_path}/${full_folder_name}"
    
    if ! mkdir -p "$full_path"; then
        echo "Ошибка при создании папки: $full_path"
        continue
    fi
    
    num_files=$((RANDOM % 10 + 1))
    file_name_part="${file_pattern%.*}"
    file_ext="${file_pattern#*.}"
    
    for ((j=0; j<num_files; j++)); do
        file_part=$(generate_name "$file_name_part")
        file_name="${file_part}_${current_date}.${file_ext}"
        file_path="${full_path}/${file_name}"
        
        if dd if=/dev/zero of="$file_path" bs=1M count=$file_size status=none 2>/dev/null; then
            actual_size=$(du -h "$file_path" | cut -f1)
            echo "$file_path $current_date $actual_size" | sudo tee -a "$log_file"
        else
            echo "Ошибка создания файла: $file_path"
            [ -f "$file_path" ] && rm -f "$file_path"
        fi
    done

    folder_count=$((folder_count + 1))
done
end_time=$(date +"%Y-%m-%d %H:%M:%S")
end_seconds=$(date +%s)
duration=$((end_seconds - start_seconds))

echo "Время начала: $start_time" | sudo tee -a "$log_file"
echo "Время окончания: $end_time" | sudo tee -a "$log_file"
echo "Общее время работы: $duration секунд" | sudo tee -a "$log_file"