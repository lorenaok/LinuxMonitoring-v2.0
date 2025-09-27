#!/bin/bash

if [ $# -ne 3 ]; then
    echo "Error: please input 3 parameters"
    exit 1
fi

if [[ ! "$1" =~ [a-zA-Z] ]]; then
    echo "Ошибка: Названия папок должны содержать английские буквы"
    exit 1
fi

num=${#1};
if [[ $num -gt 7 ]]; then
    echo "Ошибка: Название папок должно содержать не более 7 знаков"
    exit 1
fi

if [[ ! "$2" =~ [a-zA-Z] ]]; then
    echo "Ошибка: Названия файлов и расширений должны содержать английские буквы"
    exit 1
fi

char="$2"
beforedot="${char%.*}"
len=${#beforedot};
if [[ $len -gt 7 ]]; then
    echo "Ошибка: Название файла должно содержать не более 7 знаков"
    exit 1
fi
afterdot="${char#*.}"
lengths=${#afterdot};
if [[ $lengths -gt 3 ]]; then
    echo "Ошибка: Расширение файла должно содержать не более 3 знаков"
    exit 1
fi
three="$3"
param="${three%*mb}"
if [[ ! "$param" =~ ^(100|[1-9][0-9]?)$ ]] || [[ ! "$3" == *mb ]]; then
    echo "Pазмер файла (в Мегабайтах, но не более 100). Пример ввода: 3mb"
    exit 1
fi

chmod a+rwx func.sh
source func.sh