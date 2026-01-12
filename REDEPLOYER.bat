@echo off
echo ========================================
echo Redepoiement de l'application MeetSpace
echo ========================================
echo.

cd /d "%~dp0"
echo Repertoire du projet: %CD%
echo.

echo Etape 1: Compilation avec Maven...
call mvn clean package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR lors de la compilation!
    pause
    exit /b 1
)
echo.
echo Compilation reussie!
echo.

echo Etape 2: Copie du WAR vers WildFly...
set WILDFLY_DEPLOY_DIR=C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\standalone\deployments

if not exist "%WILDFLY_DEPLOY_DIR%" (
    echo.
    echo ATTENTION: Le repertoire WildFly n'existe pas!
    echo Chemin attendu: %WILDFLY_DEPLOY_DIR%
    echo.
    echo Veuillez modifier la variable WILDFLY_DEPLOY_DIR dans ce script
    echo avec le chemin correct vers votre dossier deployments de WildFly.
    echo.
    pause
    exit /b 1
)

echo Suppression de l'ancienne version (si elle existe)...
if exist "%WILDFLY_DEPLOY_DIR%\room-reservation.war" (
    del /F /Q "%WILDFLY_DEPLOY_DIR%\room-reservation.war"
    timeout /t 2 /nobreak >nul
)

echo Copie du nouveau WAR...
copy /Y target\room-reservation.war "%WILDFLY_DEPLOY_DIR%\"
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Redepoiement reussi!
    echo ========================================
    echo.
    echo Le fichier WAR a ete copie vers:
    echo %WILDFLY_DEPLOY_DIR%\room-reservation.war
    echo.
    echo WildFly devrait detecter automatiquement le nouveau fichier
    echo et redepoyer l'application dans quelques secondes.
    echo.
    echo Accedez a l'application sur:
    echo http://localhost:8080/room-reservation
    echo.
    echo Identifiants par defaut:
    echo   Admin: admin / Admin#123
    echo   User:  user / User#123
    echo ========================================
) else (
    echo ERREUR lors de la copie!
    echo Verifiez que:
    echo   1. WildFly est demarre
    echo   2. Le chemin vers le dossier deployments est correct
    echo   3. Vous avez les droits d'ecriture
)
echo.
pause

