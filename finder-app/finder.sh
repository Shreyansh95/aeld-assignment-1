#!/bin/bash

if [ $# -lt 2 ]; then
  echo "Please enter 2 arguments to run this script. For example ./finder.sh <Directory> <search_String>"
  exit 1
fi

FILES_DIR=$1
SEARCH_STR=$2

if [ -d $1 ]; then
  
  X=$(find $FILES_DIR -type f | wc -l ) 
  Y=$(grep -r $SEARCH_STR $FILES_DIR | wc -l)

  echo "The number of files are $X and the number of matching lines are $Y"

else
  echo "Entered directory does not exist. Try entering the full path to the directory or make sure the directory exists"
  exit 1
fi


exit 0


