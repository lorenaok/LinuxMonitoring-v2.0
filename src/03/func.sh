#!/bin/bash

if [ $1 -eq 1 ]; then
    echo "Please enter log file name"
    read -r log_file
    if [ ! -f "$log_file" ]; then
        echo "Error: File $log_file does not exist!" >&2
        exit 1
    fi
    
    while IFS= read -r line; do
    if [[ "$line" == *"/"* ]]; then
    path=$(echo "$line" | awk '{print $1}')
            parent_dir=$(dirname "$path")
                rm -rf "$parent_dir"
    fi
    done < "$log_file"
fi

if [ $1 -eq 2 ]; then
    echo "Please start time of file creation YYYY-MM-DD HH:MM"
    read -r start_time
    echo "Please end time of file creation YYYY-MM-DD HH:MM"
    read -r end_time
    find /opt /tmp/ /var/tmp/ -type f -newermt "$start_time" ! -newermt "$end_time + 1 second" -exec rm -vf {} \;
    find /opt /tmp /var/tmp \( ! -path /var/tmp -a ! -path /opt -a ! -path /tmp \) -type d -newermt "$start_time" ! -newermt "$end_time + 1 second" -exec rm -rvf {} \;

fi

if [ $1 -eq 3 ]; then
echo "Enter the name mask (symbols, underscore, date)"
read -r mask
letters="${mask%_*}"
date="${mask#_*}"
    echo "Removing files and folders with mask $date"
    find / -type f -name "${date}*" -exec rm -vf {} \;
    find / -type d -name "${date}*" -exec rm -rvf {} \;

fi