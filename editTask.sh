#!/bin/bash
# Edit a task. Needs userInput.sh loaded first (uses ask_id, ask_title, ask_priority)

edit_task() {
    if [ $(wc -l < todo.txt) -le 1 ]; then
        echo "No tasks available."
        return
    fi

    ask_id
    line_number=$((id + 1)) 

    # get the current values of the task
    line=$(sed -n "${line_number}p" todo.txt)
    title=$(echo "$line" | cut -d'|' -f2)
    description=$(echo "$line" | cut -d'|' -f3)
    priority=$(echo "$line" | cut -d'|' -f4)
    status=$(echo "$line" | cut -d'|' -f5)

    echo "1. Title"
    echo "2. Description"
    echo "3. Priority"
    read -p "What do you want to edit (1-3): " choice

    case "$choice" in
        1) ask_title ;;
        2) read -p "New description (leave empty to clear): " description ;;
        3) ask_priority ;;
        *) echo "Invalid choice. Choose 1, 2, or 3."; return ;;
    esac

    # replace that line in the file
    sed -i "${line_number}c\\$id|$title|$description|$priority|$status" todo.txt
    echo "Task $id updated successfully."
}