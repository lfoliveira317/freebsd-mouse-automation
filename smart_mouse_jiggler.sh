#!/bin/sh

# This script moves the mouse only when the user has been idle for a specified time.

# Set the idle time threshold in milliseconds (20 seconds = 20000 ms)
IDLE_TIME_THRESHOLD=20000

# Ensure xprintidle is installed
if ! command -v xprintidle >/dev/null 2>&1; then
  echo "Error: xprintidle is not installed. Please install it with \"sudo pkg install xprintidle\""
  exit 1
fi

# Ensure xdotool is installed
if ! command -v xdotool >/dev/null 2>&1; then
  echo "Error: xdotool is not installed. Please install it with \"sudo pkg install xdotool\""
  exit 1
fi

# Set the display environment variable for cron
export DISPLAY=:0

while true; do
  # Get the current idle time in milliseconds
  IDLE_TIME=$(xprintidle)

  # Check if the idle time exceeds the threshold
  if [ "$IDLE_TIME" -gt "$IDLE_TIME_THRESHOLD" ]; then
    # Get screen dimensions
    SCREEN_WIDTH=$(xdotool getdisplaygeometry | awk 	'{print $1}')
    SCREEN_HEIGHT=$(xdotool getdisplaygeometry | awk 	'{print $2}')

    # Generate random coordinates
    RANDOM_X=$(( ( RANDOM % SCREEN_WIDTH )  + 1 ))
    RANDOM_Y=$(( ( RANDOM % SCREEN_HEIGHT ) + 1 ))

    # Move the mouse to the random coordinates
    xdotool mousemove $RANDOM_X $RANDOM_Y
  fi

  # Wait for 1 second before checking again
  sleep 1
done
