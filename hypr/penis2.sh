#!/usr/bin/env bash

# Даем доку 0.2 секунды спокойно подняться или закрыться, чтобы не было спама процессов
LOCKED=0

run_dock() {
    if [ "$LOCKED" -eq 0 ]; then
        LOCKED=1
        # Стартуем док в фоне без принудительных отступов
        nwg-dock-hyprland -p bottom -l top &
        sleep 0.2
        LOCKED=0
    fi
}

kill_dock() {
    if [ "$LOCKED" -eq 0 ]; then
        LOCKED=1
        pkill -f nwg-dock-hyprland
        sleep 0.2
        LOCKED=0
    fi
}

check_workspace() {
    # Получаем чистое число окон на ТЕКУЩЕМ воркспейсе
    local count_windows=$(hyprctl activeworkspace -j | jq -r '.windows')

    if [ "$count_windows" -eq 0 ]; then
        run_dock
    else
        kill_dock
    fi
}

# 1. Запускаем бесконечный мониторинг сокета Hyprland в фоне
socat -U - UNIX-CONNECT:$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock | while read -r line; do
    case "$line" in
        "workspace>>"*|"openwindow>>"*|"closewindow>>"*)
            # Микро-задержка, чтобы Hyprland успел обновить JSON в памяти
            sleep 0.05
            check_workspace
            ;;
    esac
done &

# 2. Самый первый запуск проверки при старте системы
check_workspace

# Держим скрипт активным
wait
