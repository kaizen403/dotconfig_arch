#!/bin/bash
# Calendar data for eww desktop widget - outputs JSON

MONTH=$(date +"%B")
YEAR=$(date +"%Y")
TODAY=$(date +"%-d")

# Day of week for 1st of month (1=Mon, 7=Sun)
FIRST_DOW=$(date -d "$(date +%Y-%m)-01" +%u)
FIRST_DOW=$((FIRST_DOW - 1))  # 0-indexed: 0=Mon, 6=Sun

# Days in current month
DAYS_IN_MONTH=$(date -d "$(date +%Y-%m-01) +1 month -1 day" +"%-d")

# Build JSON with 6 week arrays
echo -n "{\"month\":\"$MONTH\",\"year\":\"$YEAR\","

for w in 0 1 2 3 4 5; do
    echo -n "\"w${w}\":["
    for d in 0 1 2 3 4 5 6; do
        idx=$((w * 7 + d))
        day=$((idx - FIRST_DOW + 1))

        if [ $day -ge 1 ] && [ $day -le $DAYS_IN_MONTH ]; then
            if [ $day -eq $TODAY ]; then
                echo -n "\"!${day}\""
            else
                echo -n "\"${day}\""
            fi
        else
            echo -n "\"\""
        fi
        [ $d -lt 6 ] && echo -n ","
    done
    echo -n "]"
    [ $w -lt 5 ] && echo -n ","
done

echo "}"
