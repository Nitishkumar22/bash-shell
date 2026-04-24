#!/bin/bash

input=$(echo "$1" | tr '[:upper:]' '[:lower:]')

if [ "$input" = "yes" ]; then
    echo "You said yes"
elif [ "$input" = "no" ]; then
    echo "You said no"
else
    echo "Invalid input"
fi