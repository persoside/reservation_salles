# Commandes à exécuter séparément

## ⚠️ IMPORTANT : Exécutez les commandes UNE PAR UNE, pas toutes ensemble !

## Étape 1 : Aller dans le répertoire du projet

```cmd
cd "C:\Users\imqd\Desktop\myAPPS\optimisation des compaigns"
```

**Appuyez sur Entrée** et attendez que la commande se termine.

## Étape 2 : Configurer le datasource

**IMPORTANT** : Assurez-vous d'être dans le bon répertoire avant d'exécuter cette commande !

```cmd
cd "C:\Users\imqd\Desktop\myAPPS\optimisation des compaigns"
```

Puis exécutez :

```cmd
"C:\Users\imqd\Desktop\pc\wildfly-39.0.0.Beta1\bin\jboss-cli.bat" --connect --file="deployment\wildfly-datasource-mysql-ready.cli"
```

**Appuyez sur Entrée** et attendez que la commande se termine.

**OU** utilisez simplement le fichier `EXECUTER_CONFIGURATION.bat` (double-clic) qui fait tout automatiquement !

---

## ✅ Solution plus simple : Utilisez les fichiers .bat

Au lieu de taper les commandes manuellement, **double-cliquez** simplement sur :

1. `DEMARRER_WILDFLY.bat` - Pour démarrer WildFly
2. `CONFIGURER_DATASOURCE.bat` - Pour configurer le datasource
3. `DEPLOYER_APPLICATION.bat` - Pour compiler et déployer

C'est beaucoup plus simple ! 😊

