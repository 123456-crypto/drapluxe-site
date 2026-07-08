@echo off
echo ========================================
echo Demarrage de DrapLuxe
echo ========================================
echo.

echo Etape 1: Verification de la base de donnees...
call npx drizzle-kit push
if %errorlevel% neq 0 (
    echo.
    echo ERREUR: Impossible de se connecter a la base de donnees
    echo.
    echo Solutions:
    echo 1. Verifiez que PostgreSQL est demarre
    echo 2. Verifiez le fichier .env
    echo 3. Utilisez une base de donnees en ligne (neon.tech)
    echo.
    pause
    exit /b
)
echo Base de donnees OK!
echo.

echo Etape 2: Demarrage du serveur...
echo.
echo ========================================
echo Le site sera accessible sur:
echo http://localhost:3000
echo ========================================
echo.
echo IMPORTANT: Apres le demarrage, ouvrez un navigateur et allez sur:
echo http://localhost:3000/api/seed
echo (pour creer les 10 produits)
echo.
echo Appuyez sur Ctrl+C pour arreter le serveur
echo.

call npm run dev
