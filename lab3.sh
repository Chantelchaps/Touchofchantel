#!/bin/bash

keep_going="yes"

while [ "$keep_going" == "yes" ]; do
    echo "---------------------------"
    echo "MY MINI MENU"
    echo "1) Say Hello"
    echo "2) Show System Time"
    echo "Q) Quit"
    echo "---------------------------"

    read -p "Enter your choice: " user_input

    case $user_input in
        1)
            echo "Hello there! Hope you are having a good day."
            ;;
        2)
            echo "The current time is: $(date)"
            ;;
        q|Q)
            echo "Exiting the script. Goodbye!"
            keep_going="no"
            ;;
        *)
            echo "Invalid input! Please choose 1, 2, or Q."
            ;;
    esac
done