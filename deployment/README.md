# Scripts de déploiement

Ce répertoire contient les scripts de configuration pour déployer l'application sur différents serveurs d'application.

## Fichiers disponibles

### WildFly

- **wildfly-datasource-mysql.cli** : Script CLI pour configurer le datasource MySQL sur WildFly
- **wildfly-datasource-postgresql.cli** : Script CLI pour configurer le datasource PostgreSQL sur WildFly

### Payara

- **payara-datasource-mysql.sh** : Script shell pour configurer le datasource MySQL sur Payara
- **payara-datasource-postgresql.sh** : Script shell pour configurer le datasource PostgreSQL sur Payara

## Utilisation

### WildFly

1. Téléchargez le driver JDBC approprié (MySQL ou PostgreSQL)
2. Modifiez le script `.cli` pour indiquer le chemin vers le driver
3. Modifiez les paramètres de connexion (URL, utilisateur, mot de passe)
4. Exécutez :
```bash
./jboss-cli.sh --connect --file=deployment/wildfly-datasource-mysql.cli
```

### Payara

1. Assurez-vous que `PAYARA_HOME` est défini
2. Modifiez les paramètres de connexion dans le script `.sh`
3. Rendez le script exécutable :
```bash
chmod +x deployment/payara-datasource-mysql.sh
```
4. Exécutez :
```bash
./deployment/payara-datasource-mysql.sh
```

## Notes importantes

- **Sécurité** : Ne commitez jamais les scripts avec des mots de passe en clair dans un dépôt public
- **Drivers JDBC** : Téléchargez les drivers depuis les sites officiels :
  - MySQL : https://dev.mysql.com/downloads/connector/j/
  - PostgreSQL : https://jdbc.postgresql.org/download/
- **Variables d'environnement** : Pour Payara, définissez `PAYARA_HOME` avant d'exécuter les scripts

