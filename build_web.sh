#!/bin/bash
# Compile le jeu en WebAssembly avec Emscripten (https://emscripten.org).
# Prerequis : emcc dans le PATH (installer emsdk puis : source emsdk_env.sh).
# Resultat : dossier web/ (index.html + .js + .wasm + .data) a publier tel quel
# sur un hebergement statique (GitHub Pages, Netlify...).
#
# Test local :  cd web && python3 -m http.server 8000   puis http://localhost:8000
set -e
cd "$(dirname "$0")"

# 1. Rassemble les ressources dans un dossier temporaire : elles seront embarquees
#    dans le "systeme de fichiers virtuel" du navigateur, a la racine (/help.png, ...).
rm -rf build_assets web
mkdir -p build_assets web
cp *.png *.ogg web_assets/DejaVuSans.ttf build_assets/
# (toutes les images .png sont chargees par le jeu via IMG_Load, on les embarque donc toutes)

# 2. Compilation
#  -sASYNCIFY  : permet de garder les boucles while (menus, jeu) : SDL_Delay rend la main au navigateur
#  -sUSE_SDL*  : SDL2, SDL2_image (png), SDL2_ttf, SDL2_mixer (ogg)
emcc levels_of_snake.c -O2 -o web/index.html \
  -sUSE_SDL=2 -sUSE_SDL_IMAGE=2 -sSDL2_IMAGE_FORMATS='["png"]' \
  -sUSE_SDL_TTF=2 -sUSE_SDL_MIXER=2 -sSDL2_MIXER_FORMATS='["ogg"]' \
  -sASYNCIFY -sALLOW_MEMORY_GROWTH -sINITIAL_MEMORY=64MB \
  --preload-file build_assets@/ \
  --shell-file web_shell.html

echo "OK : ouvrir web/index.html via un serveur local (cd web && python3 -m http.server)"
