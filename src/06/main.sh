#!/bin/bash

if [ $# -ne 0 ]; then
    echo "Error: Parameters are not needed"
    exit 1
fi

sudo goaccess nginx_access_*.log -o report.html --log-format=COMBINED