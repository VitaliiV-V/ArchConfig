#!/bin/bash

# Получаем номера всех воркспейсов (число в скобках)
workspaces=($(hyprctl workspaces | grep -oP 'ID \d+ \(\K\d+'))

# Находим минимальный отсутствующий номер (MEX)
mex=1
while [[ " ${workspaces[@]} " =~ " ${mex} " ]]; do
    mex=$((mex + 1))
done

# Создаём воркспейс и сразу переключаемся на него
hyprctl dispatch workspace $mex

echo "Создан и активирован воркспейс №$mex"
