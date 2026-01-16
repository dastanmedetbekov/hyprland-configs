#!/bin/bash

# Получаем имя основной клавиатуры
KEYBOARD=$(hyprctl devices -j | jq -r '.keyboards[] | select(.main == true) | .name')

# Если основной клавиатуры нет, берем первую реальную клавиатуру
if [ -z "$KEYBOARD" ]; then
  KEYBOARD=$(hyprctl devices -j | jq -r '.keyboards[] | select(.name != "acer-wireless-radio-control") | .name' | head -1)
fi

# Проверка: есть ли аргумент
if [ -z "$1" ]; then
  echo "Usage: $0 <layout_index>"
  exit 1
fi

# Проверка: существует ли клавиатура
if [ -z "$KEYBOARD" ]; then
  echo "No keyboard found"
  exit 2
fi

# Переключение раскладки
hyprctl switchxkblayout "$KEYBOARD" "$1"
