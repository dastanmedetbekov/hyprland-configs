#!/bin/bash
if xset q 2>/dev/null | grep "Caps Lock:   on" > /dev/null; then
    echo "🔐 CAPS LOCK ON"
else
    echo ""
fi

