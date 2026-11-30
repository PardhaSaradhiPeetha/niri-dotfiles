#!/usr/bin/env bash
count=0
tip=""

while read -r dev hot mp; do
  [ "$hot" = "1" ] || continue
  [ -n "$mp" ] || continue
  mp=$(printf '%b' "$mp")
  mp=${mp//[\"\\]/}
  count=$((count + 1))
  tip="${tip}${dev}: ${mp}\\n"
done < <(lsblk -rno NAME,HOTPLUG,MOUNTPOINT)

if [ "$count" -eq 0 ]; then
  printf '{"text":"","tooltip":""}\n'
  exit 0
fi

tip=${tip%\\n}
printf '{"text":"󰕓","tooltip":"%s","class":"mounted"}\n' "$tip"
