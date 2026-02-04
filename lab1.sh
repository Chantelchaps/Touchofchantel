#!/bin/bash
disk_line=$(df -h / | tail -1)
available_disk=$(echo $disk_line | awk '{print $5}')
disk_value=${available_disk%\%}

if [ "$disk_value" -lt 70 ]; then
        echo "Status: OK (Usage is $available_disk)"
elif [ "$disk_value" -lt 90 ]; then
        echo "Status: WARNING (Usage is $available_disk)"
else
        echo "Status: CRITICAL (Usage is $available_disk)"
fi