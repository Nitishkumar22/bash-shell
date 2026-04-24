#!/bin/bash

echo "Creating file..."
echo "Hello World" > output.txt

echo "Appending..."
echo "Another line" >> output.txt

echo "Showing .txt files:"
ls -l | grep ".txt"