#!/usr/bin/env bash

# ==============================================================================
# Rofi WiFi Menu for Waybar / Hyprland
# ==============================================================================

set -eo pipefail

notify() {
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -a "Network" -i network-wireless "$1" "$2"
    fi
}

# Check if WiFi is enabled
wifi_state=$(nmcli -fields WIFI g | tail -n 1 | xargs)

if [[ "$wifi_state" =~ "disabled" ]]; then
    toggle="󰖩  Activar Wi-Fi"
    chosen=$(echo -e "$toggle" | rofi -dmenu -i -p "Wi-Fi Desactivada" -theme-str 'window {width: 400px;} listview {lines: 1;}')
    if [[ "$chosen" == "$toggle" ]]; then
        nmcli radio wifi on
        notify "Wi-Fi" "Wi-Fi activada"
    fi
    exit 0
fi

toggle="󰖪  Desactivar Wi-Fi"
rescan="  Escanear redes"

# Get formatted WiFi list
get_wifi_list() {
    nmcli dev wifi rescan 2>/dev/null || true
    nmcli --terse --fields "IN-USE,SSID,BARS,SECURITY" device wifi list | awk -F: '
    BEGIN { OFS=" " }
    $2 != "" && !seen[$2]++ {
        in_use = ($1 == "*") ? " " : "  "
        sec = ($4 != "" && $4 != "--") ? "" : ""
        printf "%s %-3s %-24s %s\n", in_use, sec, $2, $3
    }'
}

wifi_list=$(get_wifi_list)
current_active=$(nmcli -t -f active,ssid dev wifi | grep '^yes:' | cut -d: -f2 || true)

options="$toggle\n$rescan"
if [[ -n "$current_active" ]]; then
    disconnect="󰌙  Desconectar de $current_active"
    options="$disconnect\n$options"
fi

menu_list="$options\n$wifi_list"

chosen=$(echo -e "$menu_list" | rofi -dmenu -i -p "  Wi-Fi" -theme-str 'window {width: 520px;} listview {lines: 9;}')

# If user cancelled / escaped
if [[ -z "$chosen" ]]; then
    exit 0
fi

if [[ "$chosen" == "$toggle" ]]; then
    nmcli radio wifi off
    notify "Wi-Fi" "Wi-Fi desactivada"
    exit 0
elif [[ "$chosen" == "$rescan" ]]; then
    notify "Wi-Fi" "Escaneando redes..."
    exec "$0"
elif [[ -n "$current_active" && "$chosen" == "$disconnect" ]]; then
    nmcli con down id "$current_active" 2>/dev/null || nmcli device disconnect wlan0 2>/dev/null || true
    notify "Wi-Fi" "Desconectado de $current_active"
    exit 0
fi

# Clean SSID name from chosen row
# Removes the status mark ( / space) and security icon (/) from the start and signal bars from the end
chosen_ssid=$(echo "$chosen" | sed -E 's/^[ ]+(|)[[:space:]]+//' | sed -E 's/[[:space:]]+[_.*-]*[▂▄▆█]*$//' | sed 's/[[:space:]]*$//')

if [[ -z "$chosen_ssid" ]]; then
    exit 0
fi

# Check if connection already exists in NetworkManager saved profiles
if nmcli -g NAME connection | grep -Fxq "$chosen_ssid"; then
    if nmcli connection up id "$chosen_ssid"; then
        notify "Wi-Fi" "Conectado con éxito a $chosen_ssid"
    else
        notify "Error Wi-Fi" "No se pudo conectar a $chosen_ssid"
    fi
else
    # Password required for secure network
    if [[ "$chosen" =~ "" ]]; then
        wifi_password=$(rofi -dmenu -password -p "Contraseña para \"$chosen_ssid\":" -theme-str 'window {width: 440px;} listview {lines: 0;}')
        if [[ -n "$wifi_password" ]]; then
            if nmcli device wifi connect "$chosen_ssid" password "$wifi_password"; then
                notify "Wi-Fi" "Conectado con éxito a $chosen_ssid"
            else
                notify "Error Wi-Fi" "Fallo de conexión o contraseña incorrecta"
            fi
        fi
    else
        if nmcli device wifi connect "$chosen_ssid"; then
            notify "Wi-Fi" "Conectado con éxito a $chosen_ssid"
        else
            notify "Error Wi-Fi" "No se pudo conectar a $chosen_ssid"
        fi
    fi
fi
