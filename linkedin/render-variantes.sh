#!/bin/sh
# Exporta as 10 opções de capa (perfil pessoal) em 2x para linkedin/variantes/.
# Uso: sh linkedin/render-variantes.sh [n ...]   (sem argumentos renderiza todas)
cd "$(dirname "$0")"
mkdir -p variantes
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for n in ${@:-1 2 3 4 5 6 7 8 9 10}; do
  "$CHROME" --headless=new --disable-gpu --use-angle=swiftshader --enable-unsafe-swiftshader \
    --hide-scrollbars --force-device-scale-factor=2 --window-size=1584,396 \
    --virtual-time-budget=8000 --screenshot="$PWD/variantes/capa-$(printf %02d "$n").png" \
    "file://$PWD/variantes.html?n=$n" 2>/dev/null &
done
wait
