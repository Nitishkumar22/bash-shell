#!/bin/bash

greet() {
    echo "Hello, $1!"
}

add_numbers() {
    SUM=$(( $1 + $2 ))
    echo "Sum: $SUM"
}

greet "Nitish"
add_numbers 5 7