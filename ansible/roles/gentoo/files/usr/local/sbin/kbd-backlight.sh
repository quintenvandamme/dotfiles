#!/bin/sh

brightness=/sys/class/leds/asus::kbd_backlight/brightness

# Wacht maximaal 10 seconden tot het apparaat beschikbaar is.
i=0
while [ ! -w "$brightness" ] && [ "$i" -lt 10 ]; do
    sleep 1
    i=$((i + 1))
done

if [ ! -w "$brightness" ]; then
    echo "Keyboard-backlight brightness-bestand niet beschikbaar: $brightness" >&2
    exit 1
fi

echo 3 > "$brightness"
