#!/bin/bash

# Compilation du projet
gcc -o jeu_levels_of_snake levels_of_snake.c -lSDL2 -lSDL2_image -lSDL2_ttf -lSDL2_mixer -lm

# Vérification de la réussite
if [ $? -eq 0 ]; then
    clear
    echo "Compilation réussie. Exécution du programme..."
    ./jeu_levels_of_snake
else
    echo "Erreur de compilation."
fi