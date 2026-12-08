#!/bin/bash
if [ ! -t 0 ]; then
    alacritty -o "window.dimensions.columns=24" -o "window.dimensions.lines=5" -e "$0" "$@"
    exit 0
fi
echo "=======ShellTIMER======="
echo "      Use 2 digits:"
read -n 2 -r -p "      Hours: " hour
printf "\033[2K\r"
read -n 2 -r -p "      Minutes: " min
printf "\033[2K\r"
read -n 2 -r -p "      Seconds: " sec
TIMER_SET=$(printf "%02d:%02d:%02d" "$hour" "$min" "$sec")
printf "\033[2K\r\033[1A\033[2K\rTimer set for %02d:%02d:%02d" "$hour" "$min" "$sec"
echo
read -n 1 -r -p "Start the timer? [y/n]:"
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
fi
printf "\033[2K\r\033[1A\033[2K\r\n        %02d:%02d:%02d" "$hour" "$min" "$sec"
while [ "$hour" -gt 0 ] || [ "$min" -gt 0 ] || [ "$sec" -gt 0 ]; do
  sleep 1
  ((sec--))
  if [ "$sec" = -1 ]
  then
    sec=59
    ((min--))
  fi
  if [ "$min" = -1 ]
  then
    min=59
    ((hour--))
  fi
  printf "\033[2K\r        %02d:%02d:%02d" "$hour" "$min" "$sec"
done
printf "\n"
notify-send -t 0 -i preferences-system-time "Timer" " $TIMER_SET\nTIME IS UP!"
pw-play /usr/share/sounds/freedesktop/stereo/alarm-clock-elapsed.oga
