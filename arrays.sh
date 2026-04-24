#!/bin/bash

FRUITS=("apple" "banana" "cherry" "date")

echo "All fruits: ${FRUITS[@]}"
echo "First fruit: ${FRUITS[0]}"
echo "Last fruit: ${FRUITS[${#FRUITS[@]}-1]}"

echo "Looping:"
for FRUIT in "${FRUITS[@]}"; do
    echo "$FRUIT"
done