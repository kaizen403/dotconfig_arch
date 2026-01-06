#!/usr/bin/env bash
# Todo manager for eww widget

TODO_FILE="$HOME/.local/share/eww-todos.txt"

# Ensure directory and file exist
mkdir -p "$(dirname "$TODO_FILE")"
touch "$TODO_FILE"

case "$1" in
    list)
        # Verify file is not empty before attempting to list
        if [ -s "$TODO_FILE" ]; then
            # Use jq to create a proper JSON array from lines
            # -R reads raw strings
            # -s slurp all inputs into an array
            # -c compact output
            cat "$TODO_FILE" | jq -R -s -c 'split("\n")[:-1]'
        else
            echo "[]"
        fi
        ;;
    add)
        shift
        text="$*"
        # Clean inputs
        if [ -n "$text" ] && [ "$text" != "''" ] && [ "$text" != "" ]; then
             echo "$text" >> "$TODO_FILE"
        fi
        ;;
    delete)
        shift
        text="$*"
        if [ -n "$text" ]; then
            # Create temp file
            touch "${TODO_FILE}.tmp"
            # Filter out the exact line matching the text
            grep -vxF "$text" "$TODO_FILE" > "${TODO_FILE}.tmp"
            mv "${TODO_FILE}.tmp" "$TODO_FILE"
        fi
        ;;
    clear)
        > "$TODO_FILE"
        ;;
esac
