#!/bin/sh

# This script moves the mouse to a random location every 60 seconds.

# Ensure xdotool is installed
if ! command -v xdotool >/dev/null 2>&1; then
  echo "Error: xdotool is not installed. Please install it with \"sudo pkg install xdotool\""
  exit 1
fi

# Set the display environment variable for cron
export DISPLAY=:0

while true; do
  # Get the screen resolution
  SCREEN_WIDTH=$(xdotool getdisplaygeometry | awk 	'{print $1}')
  SCREEN_HEIGHT=$(xdotool getdisplaygeometry | awk 	'{print $2}')

  # Generate random coordinates
  RANDOM_X=$(( ( RANDOM % SCREEN_WIDTH )  + 1 ))
  RANDOM_Y=$(( ( RANDOM % SCREEN_HEIGHT ) + 1 ))

  # Move the mouse to the random coordinates
  xdotool mousemove $RANDOM_X $RANDOM_Y

  # Wait for 60 seconds
  sleep 60
done
