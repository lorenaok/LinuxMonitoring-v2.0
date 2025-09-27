#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Input only one parameter (1-4)"
    echo "1 - Sort by status code"
    echo "2 - Sort by unique IPs"
    echo "3 - Sort by code errors"
    echo "4 - Sort by unique IPs that occur among failed requests"
    exit 1
fi

if [[ ! "$1" =~ ^[1-4]$ ]]; then
    echo "Input only one parameter (1-4)"
    echo "1 - Sort by status code"
    echo "2 - Sort by unique IPs"
    echo "3 - Sort by code errors"
    echo "4 - Sort by unique IPs that occur among failed requests"
    exit 1
fi
chmod a+rwx func.sh
source func.sh