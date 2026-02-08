#!/bin/bash
echo "Starting IoT sensor simulator..."

while true; do
  TEMP=$((20 + RANDOM % 10))
  mosquitto_pub -t building/temp -m $TEMP

  VAL=$((RANDOM % 10))
  if [ $VAL -gt 7 ]; then MOTION="MOTION DETECTED"; else MOTION="CLEAR"; fi
  mosquitto_pub -t building/motion -m "$MOTION"

  VAL=$((RANDOM % 2))
  if [ $VAL -eq 0 ]; then DOOR="LOCKED"; else DOOR="UNLOCKED"; fi
  mosquitto_pub -t building/door -m "$DOOR"

  sleep 2
done
