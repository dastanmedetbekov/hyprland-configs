#!/usr/bin/env sh

# Пути к шейдерам (только чёрный фон)
BW_SOFT="$HOME/.config/hypr/bw-soft.frag"
BW_HIGH_CONTRAST="$HOME/.config/hypr/bw-high-contrast.frag"
SEPIA_DARK="$HOME/.config/hypr/sepia-dark.frag"
AMBER_DARK="$HOME/.config/hypr/amber-dark.frag"

# Файл состояния
STATE_FILE="/tmp/hypr-vision-mode.state"

# Читаем текущий режим
if [ -f "$STATE_FILE" ]; then
    MODE=$(cat "$STATE_FILE")
else
    MODE=0
fi

# Цикл: 0 → 1 → 2 → 3 → 4 → 0
NEXT_MODE=$(( (MODE + 1) % 5 ))

# Выключаем hyprsunset (работаем только с шейдерами)
hyprctl hyprsunset identity >/dev/null 2>&1

case $NEXT_MODE in
    0)
        # Нормальный режим
        hyprctl keyword decoration:screen_shader "" >/dev/null 2>&1
        hyprctl notify 2 1500 "rgb(00ff00)" "📺 Normal"
        ;;
    1)
        # Чёрный + серый мягко (щадящий для глаз при долгой работе)
        hyprctl keyword decoration:screen_shader "$BW_SOFT" >/dev/null 2>&1
        hyprctl notify 2 1500 "rgb(888888)" "⚪ B&W Soft"
        ;;
    2)
        # Чёрный + белый с контрастом (когда нужна точность, кодинг)
        hyprctl keyword decoration:screen_shader "$BW_HIGH_CONTRAST" >/dev/null 2>&1
        hyprctl notify 2 1500 "rgb(ffffff)" "⚫ B&W Sharp"
        ;;
    3)
        # Коричневая сепия на чёрном (очень комфортно, как старая книга)
        hyprctl keyword decoration:screen_shader "$SEPIA_DARK" >/dev/null 2>&1
        hyprctl notify 2 1500 "rgb(cc8844)" "🟫 Sepia"
        ;;
    4)
        # Янтарный (как старый ЭЛТ монитор — очень щадящий)
        hyprctl keyword decoration:screen_shader "$AMBER_DARK" >/dev/null 2>&1
        hyprctl notify 2 1500 "rgb(ffbf00)" "🟨 Amber"
        ;;
esac

echo "$NEXT_MODE" > "$STATE_FILE"

