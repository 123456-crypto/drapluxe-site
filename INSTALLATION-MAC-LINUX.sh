#!/bin/bash

echo "========================================"
echo "Installation de DrapLuxe"
echo "========================================"
echo ""

echo "Etape 1: Verification de Node.js..."
if ! command -v node &> /dev/null
then
    echo "ERREUR: Node.js n'est pas installé !"
    echo "Téléchargez-le depuis: https://nodejs.org/"
    echo "Installez la version LTS recommandée"
    exit 1
fi
echo "Node.js OK!"
echo ""

echo "Etape 2: Installation des dépendances..."
npm install
if [ $? -ne 0 ]; then
    echo "ERREUR lors de l'installation des dépendances"
    exit 1
fi
echo "Dépendances OK!"
echo ""

echo "Etape 3: Création du fichier .env..."
if [ ! -f .env ]; then
    echo "DATABASE_URL=postgresql://postgres:postgres@localhost:5432/drapluxe" > .env
    echo "Fichier .env créé"
else
    echo "Fichier .env existe déjà"
fi
echo ""

echo "========================================"
echo "IMPORTANT: Configuration de la base de données"
echo "========================================"
echo ""
echo "Vous avez 2 options:"
echo ""
echo "OPTION A (FACILE): Utiliser une base de données en ligne"
echo "  1. Allez sur https://neon.tech"
echo "  2. Créez un compte gratuit"
echo "  3. Créez une nouvelle base de données"
echo "  4. Copiez l'URL de connexion"
echo "  5. Ouvrez le fichier .env et remplacez DATABASE_URL par votre URL"
echo ""
echo "OPTION B (AVANCÉ): Installer PostgreSQL localement"
echo "  Mac: brew install postgresql"
echo "  Linux: sudo apt-get install postgresql"
echo ""
echo "Après avoir configuré la base de données:"
echo "  1. Exécutez: ./START-DEV.sh"
echo ""

chmod +x START-DEV.sh
