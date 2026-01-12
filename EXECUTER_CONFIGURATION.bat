@echo off
echo ========================================
echo Configuration du datasource MySQL
echo ========================================
echo.
echo Cette commande va configurer le datasource MySQL dans WildFly.
echo.
echo VERIFICATIONS:
echo [ ] WildFly est demarre (fenetre standalone.bat ouverte)
echo [ ] MySQL est demarre
echo [ ] La base room_reservation existe
echo.
pause
echo.
echo Execution de la commande...
echo.

cd /d "%~dp0"

"C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin\jboss-cli.bat" --connect --file="deployment\wildfly-datasource-mysql-ready.cli"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo SUCCES! Datasource configure avec succes!
    echo ========================================
    echo.
    echo Vous pouvez maintenant deployer l'application.
    echo Utilisez DEPLOYER_APPLICATION.bat
) else (
    echo.
    echo ========================================
    echo ERREUR lors de la configuration!
    echo ========================================
    echo.
    echo Verifiez:
    echo 1. WildFly est bien demarre
    echo 2. Le fichier deployment\wildfly-datasource-mysql-ready.cli existe
    echo 3. MySQL est demarre et accessible
    echo.
)

pause

