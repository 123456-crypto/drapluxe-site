@echo off
echo ========================================
echo Installation de DrapLuxe
echo ========================================
echo.

echo Etape 1: Verification de Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERREUR: Node.js n'est pas installe !
    echo Telechargez-le depuis: https://nodejs.org/
    echo Installez la version LTS recommandee
    pause
    exit /b
)
echo Node.js OK!
echo.

echo Etape 2: Installation des dependances...
call npm install
if %errorlevel% neq 0 (
    echo ERREUR lors de l'installation des dependances
    pause
    exit /b
)
echo Dependances OK!
echo.

echo Etape 3: Creation du fichier .env...
if not exist .env (
    echo DATABASE_URL=postgresql://postgres:postgres@localhost:5432/drapluxe > .env
    echo Fichier .env cree
) else (
    echo Fichier .env existe deja
)
echo.

echo ========================================
echo IMPORTANT: Configuration de la base de donnees
echo ========================================
echo.
echo Vous avez 2 options:
echo.
echo OPTION A (FACILE): Utiliser une base de donnees en ligne
echo   1. Allez sur https://neon.tech
echo   2. Creez un compte gratuit
echo   3. Creez une nouvelle base de donnees
echo   4. Copiez l'URL de connexion
echo   5. Ouvrez le fichier .env et remplacez DATABASE_URL par votre URL
echo.
echo OPTION B (AVANCE): Installer PostgreSQL localement
echo   1. Telechargez PostgreSQL: https://www.postgresql.org/download/windows/
echo   2. Installez-le (mot de passe: postgres)
echo   3. Le fichier .env est deja configure
echo.
echo Apres avoir configure la base de donnees:
echo   1. Executez: START-DEV.bat
echo.
pause
