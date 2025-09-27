#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Error: Input 1 parameter (1-3)"
    echo "1 - Clean by log file"
    echo "2 - Clean by creation date/time"
    echo "3 - Clean by name mask"
    exit 1
fi

if [[ ! "$1" =~ ^[1-3]$ ]]; then
    echo "Error: Input 1 parameter (1-3)"
    echo "1 - Clean by log file"
    echo "2 - Clean by creation date/time"
    echo "3 - Clean by name mask"
    exit 1
fi

chmod a+rwx func.sh
source func.sh
