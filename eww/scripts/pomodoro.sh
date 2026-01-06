#!/usr/bin/env bash
# Pomodoro timer - runs in background

POMO_FILE="/tmp/pomodoro-state"
POMO_PID_FILE="/tmp/pomodoro-pid"

WORK_TIME=1500
BREAK_TIME=300

get_state() {
    if [ -f "$POMO_FILE" ]; then
        cat "$POMO_FILE"
    else
        echo "stopped|$WORK_TIME|work"
    fi
}

save_state() {
    echo "$1|$2|$3" > "$POMO_FILE"
}

format_time() {
    local secs=$1
    printf "%02d:%02d" $((secs / 60)) $((secs % 60))
}

start_timer() {
    local state=$(get_state)
    local remaining=$(echo "$state" | cut -d'|' -f2)
    local mode=$(echo "$state" | cut -d'|' -f3)
    
    [ -f "$POMO_PID_FILE" ] && kill $(cat "$POMO_PID_FILE") 2>/dev/null
    
    (
        while [ "$remaining" -gt 0 ]; do
            save_state "running" "$remaining" "$mode"
            sleep 1
            remaining=$((remaining - 1))
        done
        
        if [ "$mode" = "work" ]; then
            notify-send "Pomodoro" "Break time!" -u normal
            save_state "stopped" "$BREAK_TIME" "break"
        else
            notify-send "Pomodoro" "Back to work!" -u normal
            save_state "stopped" "$WORK_TIME" "work"
        fi
    ) &
    
    echo $! > "$POMO_PID_FILE"
}

pause_timer() {
    [ -f "$POMO_PID_FILE" ] && kill $(cat "$POMO_PID_FILE") 2>/dev/null
    local state=$(get_state)
    local remaining=$(echo "$state" | cut -d'|' -f2)
    local mode=$(echo "$state" | cut -d'|' -f3)
    save_state "paused" "$remaining" "$mode"
}

toggle_timer() {
    local state=$(get_state)
    local status=$(echo "$state" | cut -d'|' -f1)
    
    if [ "$status" = "running" ]; then
        pause_timer
    else
        start_timer
    fi
}

reset_timer() {
    [ -f "$POMO_PID_FILE" ] && kill $(cat "$POMO_PID_FILE") 2>/dev/null
    save_state "stopped" "$WORK_TIME" "work"
}

get_display() {
    local state=$(get_state)
    local status=$(echo "$state" | cut -d'|' -f1)
    local remaining=$(echo "$state" | cut -d'|' -f2)
    local mode=$(echo "$state" | cut -d'|' -f3)
    
    echo "{\"time\": \"$(format_time $remaining)\", \"status\": \"$status\", \"mode\": \"$mode\"}"
}

case "$1" in
    start) start_timer ;;
    pause) pause_timer ;;
    toggle) toggle_timer ;;
    reset) reset_timer ;;
    *) get_display ;;
esac
