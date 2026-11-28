#!/usr/bin/env sh
# Renders og/og-card.html to public/og-image.jpg (1200x630) with headless Edge/Chrome + sharp.
# Run from the site folder:  sh og/render.sh
set -e
cd "$(dirname "$0")/.."
BROWSER="${BROWSER:-/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe}"
"$BROWSER" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
  --window-size=1200,630 --virtual-time-budget=5000 \
  --screenshot="$(pwd)/og/og-card.png" "file:///$(pwd -W 2>/dev/null || pwd)/og/og-card.html"
node -e "require('sharp')('og/og-card.png').resize(1200,630).jpeg({quality:88,mozjpeg:true}).toFile('public/og-image.jpg').then(i=>console.log('public/og-image.jpg',i.width+'x'+i.height,i.size+' bytes'))"
rm -f og/og-card.png
