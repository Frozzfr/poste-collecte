#!/bin/bash
# Usage : ./etat_systeme.sh <dossier_destination>

# Le dossier de destination est le premier argument
dossier="$1"

# Vérifie que le dossier existe et qu'on peut écrire dedans
if [ ! -d "$dossier" ] || [ ! -w "$dossier" ]; then
    echo "Erreur : '$dossier' n'existe pas ou n'est pas accessible en écriture." >&2
    exit 1
fi