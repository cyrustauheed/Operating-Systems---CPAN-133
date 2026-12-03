#!/bin/bash
# Delete a task. Needs userInput.sh loaded first (uses ask_id)

delete_task() {
    if [ $(wc -l < todo.txt) -le 1 ]; then
        echo "No tasks available."
        return
    fi

    ask_id

    # keep every line except the one that starts with that ID
    grep -v "^$id|" todo.txt > temp.txt
    mv temp.txt todo.txt

    # renumber the IDs (keeps the header line hopefully)
    (head -n 1 todo.txt; tail -n +2 todo.txt | cut -d'|' -f2- | nl -w1 -s'|') > temp.txt
    mv temp.txt todo.txt
    echo "Task deleted successfully."
}