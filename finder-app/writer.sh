#!/bin/bash

writefile=$1
writestr=$2

if [ $# -ne 2 ]; then
    echo "Error: parameters not specified"
    exit 1
fi

mkdir -p "$(dirname "$writefile")"

echo "$writestr" > "$writefile"

if [ $? -ne 0 ]; then
    echo "Error: file could not be created"
    exit 1
fi
