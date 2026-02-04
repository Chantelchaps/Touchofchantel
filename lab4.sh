#!/bin/bash

counter=0

while read -r my_line; do
    if [[ "$my_line" == *error* ]]; then
        continue
    fi
    
    echo "Processing line: $my_line"
    counter=$((counter + 1))
done < test1.txt

echo "Total lines processed: $counter"