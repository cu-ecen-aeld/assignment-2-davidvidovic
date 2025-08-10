#!/bin/bash

if [ ! $# -eq 2 ]
then
	exit 1
fi

FILESDIR=$1
SEARCHSTR=$2

if [ ! -d ${FILESDIR} ]
then
	exit 1
fi

X=$(find ${FILESDIR} -type f | wc -l)
Y=$(grep -c ${SEARCHSTR} ${FILESDIR}/* | wc -l)

echo "The number of files are ${X} and the number of matching lines are ${Y}"
