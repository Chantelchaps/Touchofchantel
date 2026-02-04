#!/bin/bash
echo "Which directory should l check?"
read user_dir
file_counter=0
total_size=0
for item in "user_dir"/*; do
        if [ -f "$item" ]; then
                current_file=$(stat -c%s "$item")
                total_size=$((total_size + current_file))
                file_counter=$((file_counter + 1))
        fi
done
echo "Found file : $file_counter"
echo "Total size: $total_size Bytes"
echo "Total size: $((total_size / 1024)) KB"
echo "Total size: $((total_size / 1048576)) MB"
