#!/usr/bin/env bash
# Construit RUSH32.exe (Windows) avec Neutralinojs à partir de ../index.html.
# Three.js est embarqué localement : l'exe fonctionne sans connexion internet.
set -euo pipefail
cd "$(dirname "$0")"

THREE_VERSION=0.160.0
mkdir -p resources

# 1. Three.js en local
if [ ! -f resources/three.module.js ]; then
  curl -fsSL "https://cdn.jsdelivr.net/npm/three@${THREE_VERSION}/build/three.module.js" -o resources/three.module.js
fi

# 2. Copie du jeu, importmap pointée vers la copie locale de Three.js
sed "s#https://cdn.jsdelivr.net/npm/three@${THREE_VERSION}/build/three.module.js#./three.module.js#" ../index.html > resources/index.html
grep -q '"three": "./three.module.js"' resources/index.html

# 3. Icône de la fenêtre
[ -f resources/icon.png ] || python3 make_icon.py resources/icon.png

# 4. Binaires Neutralino puis construction de l'exe (ressources embarquées)
[ -d bin ] || npx -y @neutralinojs/neu@11 update
npx -y @neutralinojs/neu@11 build --release --embed-resources
ls -la dist/RUSH32
