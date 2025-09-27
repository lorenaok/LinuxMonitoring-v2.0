#!/bin/bash

if [ $# -ne 6 ]; then
    echo "Error"
    exit 1
fi

if ! [ -d $1 ]; then
    echo "ОШИБКА: Указанный каталог не существует";
    exit 1
elif [ ${1: -1} != "/" ]; then
    echo "ОШИБКА: Путь до каталога должен заканчиваться на /";
    exit 1
fi

if [[ ! "$2" =~ [1-9] ]]; then
    echo "ОШИБКА: Укажите количество вложенных папок"
    exit 1
fi

if [[ ! "$3" =~ [a-zA-Z] ]]; then
    echo "Ошибка: Названия папок должны содержать английские буквы"
    exit 1
else
    test="$3"
    contains_digit=false
    for (( i=0; i<${#test}; i++ )); do
    char="${test:$i:1}"
        if [[ "$char" =~ [0-9] ]]; then
        contains_digit=true
        break
    fi
done
if $contains_digit; then
    echo "Ошибка: Параметр содержит цифру"
fi
    length=${#test};
    if [ $length -gt 7 ]; then
        echo "Ошибка: Название должно содержать не более 7 знаков"
        exit 1
    fi
fi

if [[ ! "$4" =~ [1-9] ]]; then
    echo "Ошибка: Укажите количество файлов"
    exit 1
fi

if [[ ! "$5" =~ [a-zA-Z] ]]; then
    echo "Ошибка: Параметр содержит цифру"
    exit 1
fi
char="$5"
beforedot="${char%.*}"
len=${#beforedot};
if [[ $len -gt 7 ]]; then
    echo "Ошибка: Название должно содержать не более 7 знаков"
    exit 1
fi
afterdot="${char#*.}"
lengths=${#afterdot};
if [[ $lengths -gt 3 ]]; then
    echo "Ошибка: Расширение должно содержать не более 3 знаков"
    exit 1
fi

six="$6"
param="${six%*kb}"
if [[ ! "$param" =~ ^(100|[1-9][0-9]?)$ ]] || [[ ! "$6" == *kb ]]; then
    echo "Ошибка: Размер файлов введен не верно"
    exit 1
fi

disk_size=$(df -k / | awk 'NR==2 {print $4}')
if [ $disk_size -le 1048576 ]; then
    echo "Error: Not enough memory"
    exit 1
fi
chmod a+rwx func.sh
source func.sh
