@echo off
echo Compilation et deploiement de l'application
echo.
cd /d C:\Users\imqd\Desktop\myAPPS\Reservation_salles
echo Repertoire du projet: %CD%
echo.
echo Etape 1: Compilation avec Maven...
call mvn clean package
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR lors de la compilation!
    pause
    exit /b 1
)
echo.
echo Etape 2: Copie du WAR vers WildFly...
copy target\room-reservation.war "C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\standalone\deployments\"
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Deploiement reussi!
    echo.
    echo Accedez a l'application sur:
    echo http://localhost:8080/room-reservation
    echo.
    echo Identifiants par defaut:
    echo Admin: admin / Admin#123
    echo User: user / User#123
    echo ========================================
) else (
    echo ERREUR lors de la copie!
)
echo.
pause

