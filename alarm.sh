#!/bin/bash

# -------------------------
# Play alarm.wav function
# -------------------------
play_custom_sound() {
    if command -v aplay >/dev/null 2>&1; then
        aplay alarm.wav >/dev/null 2>&1 &
    elif command -v afplay >/dev/null 2>&1; then
        afplay alarm.wav >/dev/null 2>&1 &
    elif command -v mpg123 >/dev/null 2>&1; then
        mpg123 alarm.wav >/dev/null 2>&1 &
    else
        echo -e "\a"   # fallback beep
    fi
}

echo "----- Simple Bash Alarm Clock -----"
read -p "Enter alarm time in minutes: " minutes

# Validate input
if ! [[ "$minutes" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a number."
    exit 1
fi

# Convert minutes to seconds
seconds=$((minutes * 60))

echo "Alarm set for $minutes minute(s). Waiting..."

# Countdown loop
while [ $seconds -gt 0 ]; do
    mins=$((seconds / 60))
    secs=$((seconds % 60))
    printf "\rTime left: %02d:%02d" "$mins" "$secs"
    sleep 1
    seconds=$((seconds - 1))
done

echo -e "\n\n⏰ ALARM! WAKE UP! ⏰"

# Play alarm sound 5 times
for i in {1..5}; do
    play_custom_sound
    sleep 1
done

# Snooze or Dismiss
read -p "Press 's' to snooze 1 minute, or 'd' to dismiss: " choice

if [[ "$choice" == "s" ]]; then
    echo "Snoozing for 1 minute..."
    sleep 60
    echo -e "\n\n⏰ ALARM AGAIN! WAKE UP! ⏰"

    for i in {1..5}; do
        play_custom_sound
        sleep 1
    done

else
    echo "Alarm dismissed."
fi

    
else
    echo "Alarm dismissed."
fi
