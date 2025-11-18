# Simple Bash Alarm Clock

A lightweight, terminal-based alarm clock script written in Bash. This tool is perfect for quick reminders, Pomodoro sessions, or keeping track of time without leaving your command line environment.

## Features

*   **Customizable Timer:** Input any amount of minutes.
*   **Visual Countdown:** Displays a live countdown (MM:SS) on the same line.
*   **Audible Alert:** Uses the system bell (`\a`) to alert you when time is up.
*   **Snooze Function:** Includes a built-in option to snooze for 1 minute or dismiss the alarm.
*   **Input Validation:** Ensures the user inputs a valid number.

## Prerequisites

*   **Operating System:** Linux, macOS, or Windows (via WSL/Git Bash).
*   **Shell:** Bash.
*   **Terminal Settings:** For the sound to work, your terminal emulator must have the **"Audible Bell"** enabled in its profile settings.

## Installation

1.  Save the script code into a file named `alarm.sh`.
2.  Open your terminal and navigate to the folder where you saved the file.
3.  Make the script executable by running the following command:

    ```bash
    chmod +x alarm.sh
    ```

## How to Run

1.  Run the script using the following command:

    ```bash
    ./alarm.sh
    ```

2.  **Enter Time:** When prompted, type the number of minutes you want to wait and press **Enter**.
3.  **Wait:** The script will display a countdown timer.
4.  **Alarm:** When the timer hits 00:00, the terminal will beep 10 times and display a wake-up message.
5.  **Action:**
    *   Press `s` and **Enter** to snooze for **1 minute**.
    *   Press `d` and **Enter** to dismiss the alarm and exit.

## Output
 ![screenshot](./screenshot/image.png)
