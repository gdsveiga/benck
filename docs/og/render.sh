#!/bin/sh
# Exporta as imagens de compartilhamento (1200 x 630) para assets/images/.
# Uso: sh docs/og/render.sh
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
render() { # query saida
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size=1200,630 --virtual-time-budget=8000 --screenshot="$2" "file://$PWD/og.html$1" 2>/dev/null
}
render "" "$PWD/../../assets/images/og.png"
render "?lang=en" "$PWD/../../assets/images/og-en.png"
