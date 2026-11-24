#!/bin/bash

export CLASS="Devops"
export DURATION="120 hours"

var1=10
var2=20

echo "The class is $CLASS"
echo "The Duration of the class is $DURATION"
echo "$(($var1+$var2))"

declare -i COUNT=5
COUNT=COUNT+1
echo "count is $COUNT"