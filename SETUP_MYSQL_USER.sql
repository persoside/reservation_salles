-- Script SQL pour configurer l'utilisateur MySQL roomuser
-- Exécutez ce script dans phpMyAdmin ou MySQL

-- Option 1 : Définir un mot de passe pour l'utilisateur existant
-- Remplacez 'VotreMotDePasse123' par le mot de passe que vous voulez
SET PASSWORD FOR 'roomuser'@'localhost' = PASSWORD('123456');

-- OU si PASSWORD() ne fonctionne pas (MySQL 8.0+), utilisez :
ALTER USER 'roomuser'@'localhost' IDENTIFIED BY '123456';

-- Option 2 : Si l'utilisateur n'existe pas, créez-le avec un mot de passe
-- CREATE USER 'roomuser'@'localhost' IDENTIFIED BY 'VotreMotDePasse123';

-- Créer la base de données si elle n'existe pas
CREATE DATABASE IF NOT EXISTS room_reservation CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Accorder tous les privilèges sur la base room_reservation
GRANT ALL PRIVILEGES ON room_reservation.* TO 'roomuser'@'localhost';

-- Appliquer les changements
FLUSH PRIVILEGES;

-- Vérifier que tout est correct
SELECT user, host FROM mysql.user WHERE user = 'roomuser';
SHOW GRANTS FOR 'roomuser'@'localhost';

