#!/bin/sh
# Exporta a capa da página da empresa em 2x (2256 x 382).
# Uso: sh linkedin/render-pagina.sh
cd "$(dirname "$0")"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu \
  --hide-scrollbars --force-device-scale-factor=2 --window-size=1128,191 \
  --virtual-time-budget=8000 --screenshot="$PWD/benck-linkedin-pagina-capa.png" \
  "file://$PWD/pagina.html" 2>/dev/null
