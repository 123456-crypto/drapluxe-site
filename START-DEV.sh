#!/bin/bash

echo "========================================"
echo "Démarrage de DrapLuxe"
echo "========================================"
echo ""

echo "Etape 1: Vérification de la base de données..."
npx drizzle-kit push
if [ $? -ne 0 ]; then
    echo ""
    echo "ERREUR: Impossible de se connecter à la base de données"
    echo ""
    echo "Solutions:"
    echo "1. Vérifiez que PostgreSQL est démarré"
    echo "2. Vérifiez le fichier .env"
    echo "3. Utilisez une base de données en ligne (neon.tech)"
    echo ""
    exit 1
fi
echo "Base de données OK!"
echo ""

echo "Etape 2: Démarrage du serveur..."
echo ""
echo "========================================"
echo "Le site sera accessible sur:"
echo "http://localhost:3000"
echo "========================================"
echo ""
echo "IMPORTANT: Après le démarrage, ouvrez un navigateur et allez sur:"
echo "http://localhost:3000/api/seed"
echo "(pour créer les 10 produits)"
echo ""
echo "Appuyez sur Ctrl+C pour arrêter le serveur"
echo ""

npm run dev
