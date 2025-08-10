#!/bin/bash

if [ $# -ne 2 ]; 
then
    echo "Invalid number of arguments"
    exit 1
fi

WRITEFILE=$1
WRITESTR=$2

if [ ! -d "$(dirname "$WRITEFILE")" ]; 
then
    if ! mkdir -p "$(dirname "$WRITEFILE")"; 
    then
        echo "Cannot create dir"
        exit 1
    fi
fi

if [ ! -f "$WRITEFILE" ]; 
then
    if ! touch "$WRITEFILE"; 
    then
        echo "Cannot create file"
        exit 1
    fi
fi

if ! echo "$WRITESTR" > "$WRITEFILE"; 
then
    echo "Cannot write to file $WRITEFILE"
    exit 1
fi

