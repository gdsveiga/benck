#!/bin/sh
# Exporta os covers do LinkedIn em 2x (o LinkedIn reduz e fica mais nítido).
# Uso: sh linkedin/render.sh
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
render() { # variante largura altura saida
  "$CHROME" --headless=new --disable-gpu --use-angle=swiftshader --enable-unsafe-swiftshader \
    --hide-scrollbars --force-device-scale-factor=2 --window-size="$2,$3" \
    --virtual-time-budget=8000 --screenshot="$PWD/$4" \
    "file://$PWD/cover.html?v=$1" 2>/dev/null
}
render perfil 1584 396 benck-linkedin-perfil.png
render pagina 1128 191 benck-linkedin-pagina.png
