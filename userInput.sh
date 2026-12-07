#!/bin/bash

if [ ! -s todo.txt ]; then
    echo "ID|Title|Description|Priority|Status" > todo.txt
fi
#asks user for priority and verifies it is correct input
ask_priority(){
        priority=""
    while true; do
        read -p "Priority?: " p
        case "$p" in
        "high") priority="High"
        break;;
        "medium") priority="Medium"
        break;;
        "low") priority="Low"
        break;;
        *) echo "Please enter a valid priority: high, medium, low";;
        esac
        done
}
#asks user for title and limit checks it
ask_title() {
    while true; do
        read -p "Title (max 50 characters): " title
        if [ -z "$title" ]; then
            echo "Task title cannot be blank."
        elif [ ${#title} -gt 50 ]; then
            echo "Title is too long. Maximum is 50 characters."
        else
            return
        fi
    done
}
#Ask for a task ID until it is a number from 1 to the number of tasks
ask_id() {
    count=$(($(wc -l < todo.txt) - 1))
    while true; do
        read -p "Enter task ID: " id
        #2>/dev/null redirects error output to /dev/null, so if the user enters a non-integer, it won't print an error message, and keeps screen clear
        if [ "$id" -ge 1 -a "$id" -le "$count" ] 2>/dev/null; then
            return
        fi
        echo "Task ID not found."
    done
}
create_task(){
    id=$(wc -l < todo.txt)
    ask_title
    read -p "Description (Optional): " description
    ask_priority
    echo "$id|$title|$description|$priority|To-do" >> todo.txt
    echo "Task Created: $title with description '$description' and priority $priority"
}

#create_task
#view_tasks
