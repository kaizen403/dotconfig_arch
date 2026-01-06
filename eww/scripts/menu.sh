#!/usr/bin/env bash
# Menu for eww widgets

choice=$(echo -e "Todo\nPomodoro" | rofi -dmenu -p "Menu" -theme-str '
* {
    font: "JetBrains Mono 11";
    background-color: #11111b;
    text-color: #cdd6f4;
}
window {
    width: 150px;
    location: top;
    y-offset: 40px;
    border: 1px solid #313244;
    border-radius: 8px;
}
listview { lines: 2; padding: 8px; }
element { padding: 6px 10px; border-radius: 6px; }
element selected { background-color: #1e1e2e; text-color: #66ccff; }
inputbar { enabled: false; }
')

case "$choice" in
    "Todo") eww open --toggle todo ;;
    "Pomodoro") eww open --toggle pomodoro ;;
esac
