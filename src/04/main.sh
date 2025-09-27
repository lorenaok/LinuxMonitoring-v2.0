#!/bin/bash

if [ $# -ne 0 ]; then
    echo "Error: Parameters are not needed"
    exit 1
fi
chmod a+rwx func.sh
source func.sh