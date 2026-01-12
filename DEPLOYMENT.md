# Guide de déploiement - Plateforme de réservation de salles

Ce guide explique comment déployer l'application sur WildFly ou Payara.

## Prérequis

- Java 17 ou supérieur
- Maven 3.6+
- WildFly 27+ ou Payara 6+ (ou version compatible Jakarta EE 10)
- Base de données (MySQL, PostgreSQL, H2 pour tests)

## 1. Compilation du projet

```bash
mvn clean package
```

Le fichier WAR sera généré dans `target/room-reservation.war`

## 2. Configuration de la base de données

### Option A : MySQL

1. Créer une base de données :
```sql
CREATE DATABASE room_reservation CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. Créer un utilisateur :
```sql
CREATE USER 'roomuser'@'localhost' IDENTIFIED BY 'roompass';
GRANT ALL PRIVILEGES ON room_reservation.* TO 'roomuser'@'localhost';
FLUSH PRIVILEGES;
```

### Option B : PostgreSQL

1. Créer une base de données :
```sql
CREATE DATABASE room_reservation;
```

2. Créer un utilisateur :
```sql
CREATE USER roomuser WITH PASSWORD 'roompass';
GRANT ALL PRIVILEGES ON DATABASE room_reservation TO roomuser;
```

### Option C : H2 (pour développement/test)

H2 peut être utilisé en mode embarqué. Aucune configuration supplémentaire n'est nécessaire.

## 3. Configuration du datasource

### WildFly

#### Méthode 1 : Via CLI (recommandé)

1. Démarrer WildFly :
```bash
./standalone.sh  # Linux/Mac
standalone.bat   # Windows
```

2. Connecter le CLI :
```bash
./jboss-cli.sh --connect  # Linux/Mac
jboss-cli.bat --connect  # Windows
```

3. Exécuter les commandes suivantes (remplacer les valeurs selon votre configuration) :

**Pour MySQL :**
```bash
# Ajouter le driver MySQL
module add --name=com.mysql --resources=/chemin/vers/mysql-connector-java-8.0.33.jar --dependencies=jakarta.api,jakarta.transaction.api

# Créer le datasource
data-source add \
  --name=RoomDS \
  --jndi-name=java:/jdbc/RoomDS \
  --driver-name=mysql \
  --connection-url=jdbc:mysql://localhost:3306/room_reservation?useSSL=false&serverTimezone=UTC \
  --user-name=roomuser \
  --password=roompass \
  --min-pool-size=5 \
  --max-pool-size=20

# Activer le datasource
data-source enable --name=RoomDS
```

**Pour PostgreSQL :**
```bash
# Ajouter le driver PostgreSQL
module add --name=org.postgresql --resources=/chemin/vers/postgresql-42.6.0.jar --dependencies=jakarta.api,jakarta.transaction.api

# Créer le datasource
data-source add \
  --name=RoomDS \
  --jndi-name=java:/jdbc/RoomDS \
  --driver-name=postgresql \
  --connection-url=jdbc:postgresql://localhost:5432/room_reservation \
  --user-name=roomuser \
  --password=roompass \
  --min-pool-size=5 \
  --max-pool-size=20

# Activer le datasource
data-source enable --name=RoomDS
```

#### Méthode 2 : Via fichier de configuration

Voir les fichiers `wildfly-datasource-mysql.cli` et `wildfly-datasource-postgresql.cli` dans le répertoire `deployment/`.

### Payara

#### Via asadmin

1. Démarrer Payara :
```bash
./asadmin start-domain
```

2. Créer le pool de connexions JDBC :

**Pour MySQL :**
```bash
./asadmin create-jdbc-connection-pool \
  --datasourceclassname com.mysql.cj.jdbc.MysqlDataSource \
  --restype javax.sql.DataSource \
  --property user=roomuser:password=roompass:serverName=localhost:portNumber=3306:databaseName=room_reservation \
  RoomPool

./asadmin create-jdbc-resource \
  --connectionpoolid RoomPool \
  --jndiname jdbc/RoomDS
```

**Pour PostgreSQL :**
```bash
./asadmin create-jdbc-connection-pool \
  --datasourceclassname org.postgresql.ds.PGSimpleDataSource \
  --restype javax.sql.DataSource \
  --property user=roomuser:password=roompass:serverName=localhost:portNumber=5432:databaseName=room_reservation \
  RoomPool

./asadmin create-jdbc-resource \
  --connectionpoolid RoomPool \
  --jndiname jdbc/RoomDS
```

## 4. Déploiement de l'application

### WildFly

#### Méthode 1 : Copie manuelle
```bash
cp target/room-reservation.war $WILDFLY_HOME/standalone/deployments/
```

#### Méthode 2 : Via CLI
```bash
./jboss-cli.sh --connect --command="deploy target/room-reservation.war"
```

### Payara

#### Via asadmin
```bash
./asadmin deploy target/room-reservation.war
```

#### Via interface web
Accéder à http://localhost:4848 et utiliser l'interface de déploiement.

## 5. Vérification

1. Accéder à l'application : http://localhost:8080/room-reservation
2. Se connecter avec les identifiants par défaut :
   - **Admin** : `admin` / `Admin#123`
   - **Utilisateur** : `user` / `User#123`

> **Note de sécurité** : Changez immédiatement les mots de passe par défaut après le premier déploiement !

## 6. Utilisateurs initiaux

L'application crée automatiquement les utilisateurs suivants au premier démarrage (via `DataInitializer`) :
- `admin` / `Admin#123` (rôle ADMIN)
- `user` / `User#123` (rôle USER)

## 7. Salles d'exemple

Les salles suivantes sont créées automatiquement :
- Salle Atlas (12 places, Niveau 3)
- Salle Orion (8 places, Niveau 2)
- Auditorium (80 places, Rez-de-chaussée)

## Dépannage

### Le datasource n'est pas trouvé

Vérifiez que :
1. Le datasource est bien créé et activé
2. Le nom JNDI correspond à `java:/jdbc/RoomDS`
3. Les logs du serveur ne contiennent pas d'erreurs de connexion

### Erreurs de connexion à la base de données

Vérifiez :
1. La base de données est démarrée
2. Les identifiants sont corrects
3. Le firewall autorise les connexions
4. Le driver JDBC est correctement installé

### L'application ne démarre pas

Consultez les logs du serveur :
- WildFly : `$WILDFLY_HOME/standalone/log/server.log`
- Payara : `$PAYARA_HOME/glassfish/domains/domain1/logs/server.log`

## Configuration HTTPS (Production)

Pour activer HTTPS en production, configurez un certificat SSL dans votre serveur d'application et redirigez le trafic HTTP vers HTTPS.

