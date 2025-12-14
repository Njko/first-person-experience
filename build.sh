#!/bin/bash
# Script pour créer le fichier PK3 du mod

echo "Construction du mod Overpowered Pistol..."

# Aller dans le dossier du mod
cd overpowered-pistol

# Créer le fichier PK3
zip -r ../overpowered-pistol.pk3 * -x "*.git*" "*.DS_Store"

cd ..

echo "✓ Fichier overpowered-pistol.pk3 créé avec succès !"
echo ""
echo "Pour l'utiliser :"
echo "  gzdoom -file overpowered-pistol.pk3"
echo ""
echo "Ou glissez-déposez le fichier .pk3 sur votre exécutable GZDoom/UZDoom"
