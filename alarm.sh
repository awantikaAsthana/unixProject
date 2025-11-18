#!/bin/bash

echo "----- Simple Bash Alarm Clock -----"
read -p "Enter alarm time in minutes: " minutes


if ! [[ "$minutes" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a number."
    exit 1
fi

seconds=$((minutes * 60))

echo "Alarm set for $minutes minute(s). Waiting..."

while [ $seconds -gt 0 ]; do
    mins=$((seconds / 60))
    secs=$((seconds % 60))
    printf "\rTime left: %02d:%02d" "$mins" "$secs"
    sleep 1
    seconds=$((seconds - 1))
done

echo -e "\n\n⏰ ALARM! WAKE UP! ⏰"

# Beep 10 times
for i in {1..10}; do
    echo -e "\a"
    sleep 1
done

# Snooze or Dismiss
read -p "Press 's' to snooze 1 minute, or 'd' to dismiss: " choice

if [[ "$choice" == "s" ]]; then
    echo "Snoozing for 1 minute..."
    sleep 60
    echo -e "\n\n⏰ ALARM AGAIN! WAKE UP! ⏰"

    for i in {1..5}; do
        echo -e "\a"
        sleep 1
    done

else
    echo "Alarm dismissed."
fi
