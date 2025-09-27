#!/bin/bash

LOG_FILES=(
    "nginx_access_1.log"
    "nginx_access_2.log"
    "nginx_access_3.log"
    "nginx_access_4.log"
    "nginx_access_5.log"
)

if [ "$1" -eq "1" ]; then
    awk '{print $9, $0}' "${LOG_FILES[@]}" | sort -k9 -n
elif [ "$1" -eq "2" ]; then
    awk '{print $1}' "${LOG_FILES[@]}" | sort -u
elif [ "$1" -eq "3" ]; then
    awk '($9>=400 && $9 <= 503) {print}' "${LOG_FILES[@]}"
elif [ "$1" -eq "4" ]; then
    awk '($9>=400 && $9 <= 503) {print($1)}' "${LOG_FILES[@]}" | sort -u

fi