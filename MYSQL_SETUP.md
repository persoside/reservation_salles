# Configuration MySQL - Guide rapide

Ce guide vous explique comment configurer MySQL pour l'application de réservation de salles.

## Étape 1 : Installer MySQL

Si MySQL n'est pas encore installé :

- **Windows** : Téléchargez depuis https://dev.mysql.com/downloads/installer/
- **Linux** : `sudo apt-get install mysql-server` (Ubuntu/Debian) ou `sudo yum install mysql-server` (CentOS/RHEL)
- **Mac** : `brew install mysql` ou utilisez l'installateur officiel

## Étape 2 : Démarrer MySQL

```bash
# Windows (Service)
net start MySQL80

# Linux
sudo systemctl start mysql

# Mac
brew services start mysql
```

## Étape 3 : Créer la base de données et l'utilisateur

Connectez-vous à MySQL en tant qu'administrateur :

```bash
mysql -u root -p
```

Puis exécutez les commandes suivantes (remplacez `roomuser` et `roompass` par vos valeurs) :

```sql
-- Créer la base de données
CREATE DATABASE room_reservation CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Créer l'utilisateur
CREATE USER 'roomuser'@'localhost' IDENTIFIED BY 'roompass';

-- Accorder les privilèges
GRANT ALL PRIVILEGES ON room_reservation.* TO 'roomuser'@'localhost';

-- Si vous voulez permettre l'accès depuis d'autres machines
-- CREATE USER 'roomuser'@'%' IDENTIFIED BY 'roompass';
-- GRANT ALL PRIVILEGES ON room_reservation.* TO 'roomuser'@'%';

-- Appliquer les changements
FLUSH PRIVILEGES;

-- Vérifier
SHOW DATABASES;
SELECT user, host FROM mysql.user WHERE user = 'roomuser';
```

## Étape 4 : Télécharger le driver MySQL JDBC

1. Téléchargez le driver depuis : https://dev.mysql.com/downloads/connector/j/
2. Choisissez "Platform Independent" et téléchargez le fichier ZIP
3. Extrayez le fichier `mysql-connector-java-X.X.XX.jar` (ou `mysql-connector-j-X.X.XX.jar` pour les versions récentes)

**Note** : Notez le chemin complet vers ce fichier JAR, vous en aurez besoin pour la configuration.
C:\Users\imqd\Desktop\pc\mysql-connector-j-9.5.0\mysql-connector-j-9.5.0.jar

## Étape 5 : Configurer le datasource sur votre serveur d'application

### Option A : WildFly

1. **Modifiez le script** `deployment/wildfly-datasource-mysql.cli` :
   - Remplacez `/chemin/vers/mysql-connector-java-8.0.33.jar` par le chemin réel de votre driver
   - Modifiez `localhost:3306` si votre MySQL est sur un autre serveur
   - Modifiez `roomuser` et `roompass` si vous avez utilisé d'autres valeurs

2. **Exécutez le script** :
```bash
cd $WILDFLY_HOME/bin
./jboss-cli.sh --connect --file=/chemin/vers/votre/projet/deployment/wildfly-datasource-mysql.cli
```

### Option B : Payara

1. **Modifiez le script** `deployment/payara-datasource-mysql.sh` :
   - Modifiez `localhost:3306` si nécessaire
   - Modifiez `roomuser` et `roompass` si nécessaire

2. **Rendez le script exécutable** (Linux/Mac) :
```bash
chmod +x deployment/payara-datasource-mysql.sh
```

3. **Exécutez le script** :
```bash
export PAYARA_HOME=/chemin/vers/payara
./deployment/payara-datasource-mysql.sh
```

## Étape 6 : Vérifier la connexion

### WildFly

```bash
./jboss-cli.sh --connect
data-source test-connection --name=RoomDS
```

### Payara

```bash
$PAYARA_HOME/bin/asadmin ping-connection-pool RoomPool
```

## Étape 7 : Déployer l'application

```bash
# Compiler
mvn clean package

# Déployer sur WildFly
cp target/room-reservation.war $WILDFLY_HOME/standalone/deployments/

# Ou sur Payara
$PAYARA_HOME/bin/asadmin deploy target/room-reservation.war
```

## Étape 8 : Accéder à l'application

1. Ouvrez votre navigateur : http://localhost:8080/room-reservation
2. Connectez-vous avec :
   - **Admin** : `admin` / `Admin#123`
   - **Utilisateur** : `user` / `User#123`

## Dépannage

### Erreur : "Access denied for user"

- Vérifiez que l'utilisateur existe : `SELECT user, host FROM mysql.user;`
- Vérifiez les privilèges : `SHOW GRANTS FOR 'roomuser'@'localhost';`
- Réessayez avec `FLUSH PRIVILEGES;`

### Erreur : "Unknown database"

- Vérifiez que la base existe : `SHOW DATABASES;`
- Vérifiez l'orthographe du nom de la base dans votre configuration

### Erreur : "Communications link failure"

- Vérifiez que MySQL est démarré
- Vérifiez le port (par défaut 3306)
- Vérifiez le firewall
- Si MySQL est sur une autre machine, vérifiez que l'utilisateur a les droits `@'%'` ou `@'IP_DE_VOTRE_SERVEUR'`

### Le datasource n'apparaît pas

- Vérifiez les logs du serveur d'application
- Vérifiez que le driver JDBC est correctement installé
- Vérifiez que le nom JNDI est `java:/jdbc/RoomDS` (WildFly) ou `jdbc/RoomDS` (Payara)

## Configuration avancée

### Changer le port MySQL

Si MySQL n'utilise pas le port 3306 par défaut, modifiez l'URL de connexion :
- WildFly : `--connection-url=jdbc:mysql://localhost:PORT/room_reservation...`
- Payara : `portNumber=PORT`

### Utiliser SSL

Pour activer SSL, modifiez l'URL :
- Changez `useSSL=false` en `useSSL=true`
- Ajoutez les paramètres de certificat si nécessaire

### Optimisation

Pour améliorer les performances, vous pouvez ajuster dans les scripts :
- `min-pool-size` : Nombre minimum de connexions (défaut: 5)
- `max-pool-size` : Nombre maximum de connexions (défaut: 20)

## Support

Pour plus de détails, consultez [DEPLOYMENT.md](DEPLOYMENT.md)

