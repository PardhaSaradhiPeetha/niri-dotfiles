#!/usr/bin/env bash
dev=/sys/bus/pci/devices/0000:01:00.0

if [ "$(cat "$dev/power/runtime_status" 2>/dev/null)" = "suspended" ]; then
  printf '{"text":"󰢮 off","tooltip":"RTX 2050 is suspended","class":"idle"}\n'
  exit 0
fi

out=$(nvidia-smi --query-gpu=utilization.gpu,temperature.gpu,memory.used,memory.total,power.draw --format=csv,noheader,nounits 2>/dev/null)

if [ -z "$out" ]; then
  printf '{"text":"󰢮 n/a","tooltip":"nvidia-smi returned nothing","class":"error"}\n'
  exit 0
fi

IFS=',' read -r util temp used total power <<< "$out"
util=${util// /}; temp=${temp// /}; used=${used// /}; total=${total// /}; power=${power// /}

printf '{"text":"󰢮 %s%% %s°C","tooltip":"RTX 2050\\nUtilization: %s%%\\nTemperature: %s°C\\nVRAM: %s / %s MiB\\nPower: %s W","class":"active"}\n' "$util" "$temp" "$util" "$temp" "$used" "$total" "$power"
