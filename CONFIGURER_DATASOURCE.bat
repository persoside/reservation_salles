@echo off
echo ========================================
echo Configuration du datasource MySQL pour WildFly
echo ========================================
echo.
echo IMPORTANT: Assurez-vous que:
echo 1. WildFly est demarre (utilisez DEMARRER_WILDFLY.bat)
echo 2. MySQL est demarre
echo 3. La base de donnees room_reservation existe
echo.
pause
echo.
cd /d "C:\Users\imqd\Desktop\myAPPS\optimisation des compaigns"
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR: Impossible d'acceder au repertoire du projet
    pause
    exit /b 1
)
echo Repertoire du projet: %CD%
echo.
echo Execution du script de configuration...
echo.
"C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin\jboss-cli.bat" --connect --file="deployment\wildfly-datasource-mysql-ready.cli"
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Configuration terminee avec succes!
    echo ========================================
) else (
    echo.
    echo ========================================
    echo ERREUR lors de la configuration!
    echo Verifiez que WildFly est demarre.
    echo ========================================
)
echo.
pause

