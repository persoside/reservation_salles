# Configuration de l'utilisateur MySQL roomuser

Vous n'avez pas encore défini de mot de passe pour `roomuser`. Voici comment faire :

## Méthode 1 : Via phpMyAdmin (Recommandé)

1. **Ouvrez phpMyAdmin** (http://localhost/phpmyadmin)

2. **Cliquez sur l'onglet "SQL"** en haut

3. **Copiez et collez ce script** (remplacez `VotreMotDePasse123` par votre mot de passe) :

```sql
-- Définir un mot de passe pour roomuser
ALTER USER 'roomuser'@'localhost' IDENTIFIED BY 'VotreMotDePasse123';

-- Créer la base de données si elle n'existe pas
CREATE DATABASE IF NOT EXISTS room_reservation CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Accorder les privilèges
GRANT ALL PRIVILEGES ON room_reservation.* TO 'roomuser'@'localhost';
FLUSH PRIVILEGES;
```

4. **Cliquez sur "Exécuter"**

5. **Notez votre mot de passe** - vous en aurez besoin pour le script WildFly !

## Méthode 2 : Via ligne de commande MySQL

1. Ouvrez un **invite de commandes**

2. Connectez-vous à MySQL :
```cmd
mysql -u root -p
```

3. Exécutez (remplacez `VotreMotDePasse123` par votre mot de passe) :
```sql
ALTER USER 'roomuser'@'localhost' IDENTIFIED BY 'VotreMotDePasse123';
CREATE DATABASE IF NOT EXISTS room_reservation CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT ALL PRIVILEGES ON room_reservation.* TO 'roomuser'@'localhost';
FLUSH PRIVILEGES;
```

4. Quittez MySQL :
```sql
EXIT;
```

## Méthode 3 : Via l'interface phpMyAdmin (Graphique)

1. Dans phpMyAdmin, cliquez sur **"Utilisateurs"** dans le menu de gauche
2. Trouvez `roomuser` dans la liste
3. Cliquez sur **"Modifier les privilèges"** (icône crayon)
4. Cliquez sur **"Changer le mot de passe"**
5. Entrez votre nouveau mot de passe
6. Cliquez sur **"Exécuter"**

## Après avoir défini le mot de passe

1. **Ouvrez** `deployment/wildfly-datasource-mysql-ready.cli`
2. **Trouvez la ligne 32** : `--password=roompass`
3. **Remplacez** `roompass` par votre **vrai mot de passe**
4. **Sauvegardez** le fichier

Exemple :
```
--password=VotreMotDePasse123
```

## Vérification

Pour vérifier que tout fonctionne, testez la connexion dans MySQL :

```cmd
mysql -u roomuser -p
```

Entrez votre mot de passe. Si la connexion fonctionne, c'est bon !

## Important

- **Choisissez un mot de passe fort** (au moins 8 caractères, avec lettres, chiffres)
- **Notez-le quelque part** - vous en aurez besoin pour configurer WildFly
- **Ne partagez pas** ce mot de passe publiquement

## Exemple de mot de passe sécurisé

- `RoomRes2024!`
- `MyApp#Secure123`
- `WildFly_MySQL_2024`

