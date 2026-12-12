#!/bin/bash

if [ $# -lt 2 ]; then
  echo "Please enter 2 arguments to run this script. For example ./finder.sh <Path to File> <String to append>"
  exit 1
fi


WRITEFILE=$1
WRITESTR=$2

if [ -e $WRITEFILE ]; then
  echo $WRITESTR >> $WRITEFILE

else 
  
  DIRPATH=$(dirname "$WRITEFILE")
  if mkdir -p $DIRPATH ; then
    if touch $WRITEFILE ; then
      echo $WRITESTR >> $WRITEFILE
    else
      echo "Created directory but could not create the file"
      exit 1
    fi
  else
    echo "Could not create directory"
    exit 1
  fi
fi

    
exit 0
