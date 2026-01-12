# Configuration WildFly pour Windows - Guide rapide

Ce guide vous explique comment configurer WildFly avec MySQL sur Windows.

## Votre configuration

- **WildFly** : `C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1`
- **Driver MySQL** : `C:\Users\imqd\Desktop\pc\mysql-connector-j-9.5.0\mysql-connector-j-9.5.0.jar`
- **Base de données** : `room_reservation`
- **Utilisateur MySQL** : `roomuser` (déjà créé)

## Étape 1 : Démarrer WildFly

1. Ouvrez un **invite de commandes** (cmd) ou **PowerShell** en tant qu'administrateur
2. Naviguez vers le répertoire bin de WildFly :

```cmd
cd C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin
```

3. Démarrez WildFly :

```cmd
standalone.bat
```

**Important** : Laissez cette fenêtre ouverte. WildFly doit être en cours d'exécution pour les étapes suivantes.

## Étape 2 : Vérifier que MySQL est prêt

Assurez-vous que :
- ✅ MySQL est démarré
- ✅ La base de données `room_reservation` existe
- ✅ L'utilisateur `roomuser` a les privilèges sur cette base

Si la base n'existe pas, créez-la dans phpMyAdmin :

```sql
CREATE DATABASE room_reservation CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT ALL PRIVILEGES ON room_reservation.* TO 'roomuser'@'localhost';
FLUSH PRIVILEGES;
```

## Étape 3 : Configurer le datasource MySQL

1. Ouvrez un **nouvel invite de commandes** (gardez WildFly en cours d'exécution)
2. Naviguez vers le répertoire de votre projet :

```cmd
cd C:\Users\imqd\Desktop\myAPPS\optimisation des compaigns
```

3. Modifiez le fichier `deployment/wildfly-datasource-mysql-ready.cli` :
   - Ouvrez-le avec un éditeur de texte
   - Remplacez `roompass` par votre **vrai mot de passe MySQL** (ligne 30)

4. Exécutez le script de configuration :

```cmd
C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin\jboss-cli.bat --connect --file=deployment/wildfly-datasource-mysql-ready.cli
```

**Note** : Si vous obtenez une erreur de chemin avec des espaces, utilisez des guillemets :

```cmd
"C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin\jboss-cli.bat" --connect --file="deployment\wildfly-datasource-mysql-ready.cli"
```

## Étape 4 : Vérifier la configuration

Dans le CLI de WildFly, testez la connexion :

```cmd
C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin\jboss-cli.bat --connect
```

Puis dans le CLI :

```cmd
data-source test-connection --name=RoomDS
```

Vous devriez voir : `{"outcome" => "success"}`

## Étape 5 : Compiler et déployer l'application

1. Dans votre projet, compilez l'application :

```cmd
cd C:\Users\imqd\Desktop\myAPPS\optimisation des compaigns
mvn clean package
```

2. Déployez l'application sur WildFly :

**Option A : Copie manuelle**
```cmd
copy target\room-reservation.war "C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\standalone\deployments\"
```

**Option B : Via CLI**
```cmd
"C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin\jboss-cli.bat" --connect --command="deploy target\room-reservation.war"
```

## Étape 6 : Accéder à l'application

1. Ouvrez votre navigateur
2. Accédez à : **http://localhost:8080/room-reservation**
3. Connectez-vous avec :
   - **Admin** : `admin` / `Admin#123`
   - **Utilisateur** : `user` / `User#123`

## Commandes utiles WildFly

### Démarrer WildFly
```cmd
cd C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin
standalone.bat
```

### Arrêter WildFly
Dans le CLI :
```cmd
shutdown
```

Ou appuyez sur `Ctrl+C` dans la fenêtre où WildFly tourne.

### Voir les logs
Les logs sont dans : `C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\standalone\log\server.log`

### Vérifier les datasources
```cmd
jboss-cli.bat --connect
/subsystem=datasources:read-resource(recursive=true)
```

## Dépannage

### Erreur : "Address already in use"
Le port 8080 est déjà utilisé. Soit :
- Arrêtez l'autre application qui utilise le port
- Ou changez le port de WildFly dans `standalone/configuration/standalone.xml`

### Erreur : "Connection refused"
WildFly n'est pas démarré. Démarrez-le avec `standalone.bat`

### Erreur : "Module already exists"
Le module MySQL est déjà installé. C'est normal, vous pouvez continuer.

### Erreur : "Access denied for user"
- Vérifiez le mot de passe dans le script CLI
- Vérifiez que l'utilisateur `roomuser` existe dans MySQL
- Vérifiez les privilèges : `SHOW GRANTS FOR 'roomuser'@'localhost';`

### L'application ne démarre pas
Consultez les logs : `wildfly-39.0.0.Beta1\standalone\log\server.log`

## Prochaines étapes

Une fois tout configuré, vous pouvez :
1. Accéder à l'interface d'administration : http://localhost:8080/room-reservation/admin
2. Créer de nouveaux utilisateurs via l'interface admin
3. Gérer les salles et réservations

## Configuration des variables d'environnement (optionnel)

Pour faciliter l'utilisation, vous pouvez créer une variable d'environnement :

1. Ouvrez "Variables d'environnement" dans Windows
2. Créez `WILDFLY_HOME` = `C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1`
3. Ajoutez `%WILDFLY_HOME%\bin` au PATH

Ensuite, vous pourrez utiliser simplement :
```cmd
jboss-cli.bat --connect
```

