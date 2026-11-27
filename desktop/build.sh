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

# Chargeur glTF (addon Three.js) pour les vrais modèles de motos
for f in loaders/GLTFLoader.js utils/BufferGeometryUtils.js; do
  if [ ! -f "resources/addons/$f" ]; then
    mkdir -p "resources/addons/$(dirname "$f")"
    curl -fsSL "https://cdn.jsdelivr.net/npm/three@${THREE_VERSION}/examples/jsm/$f" -o "resources/addons/$f"
  fi
done

# 2. Copie du jeu, importmap pointée vers les copies locales de Three.js et de ses addons
sed -e "s#https://cdn.jsdelivr.net/npm/three@${THREE_VERSION}/build/three.module.js#./three.module.js#" \
    -e "s#https://cdn.jsdelivr.net/npm/three@${THREE_VERSION}/examples/jsm/#./addons/#" ../index.html > resources/index.html
grep -q '"three": "./three.module.js"' resources/index.html
grep -q '"three/addons/": "./addons/"' resources/index.html

# Modèles 3D réels éventuels (../models/*.glb) embarqués dans l'exe
rm -rf resources/models
if compgen -G "../models/*.glb" > /dev/null; then mkdir -p resources/models && cp ../models/*.glb resources/models/; fi

# 3. Icône de la fenêtre
[ -f resources/icon.png ] || python3 make_icon.py resources/icon.png

# 4. Binaires Neutralino puis construction de l'exe (ressources embarquées)
[ -d bin ] || npx -y @neutralinojs/neu@11 update
npx -y @neutralinojs/neu@11 build --release --embed-resources
ls -la dist/RUSH32
