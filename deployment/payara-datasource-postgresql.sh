#!/bin/bash
# Script de configuration du datasource PostgreSQL pour Payara
# Usage: ./payara-datasource-postgresql.sh
# 
# IMPORTANT: Modifiez les valeurs suivantes selon votre configuration :
# - localhost:5432 : adresse et port de votre serveur PostgreSQL
# - room_reservation : nom de votre base de données
# - roomuser : nom d'utilisateur PostgreSQL
# - roompass : mot de passe PostgreSQL

ASADMIN="${PAYARA_HOME}/bin/asadmin"

# Supprimer le pool et la ressource existants s'ils existent
$ASADMIN delete-jdbc-resource jdbc/RoomDS 2>/dev/null
$ASADMIN delete-jdbc-connection-pool RoomPool 2>/dev/null

# Créer le pool de connexions JDBC
$ASADMIN create-jdbc-connection-pool \
  --datasourceclassname org.postgresql.ds.PGSimpleDataSource \
  --restype javax.sql.DataSource \
  --property user=roomuser:password=roompass:serverName=localhost:portNumber=5432:databaseName=room_reservation \
  --description "Pool de connexions pour Room Reservation" \
  --isolationlevel read-committed \
  --maxpoolsize 20 \
  --minpoolsize 5 \
  --poolresize 2 \
  RoomPool

# Créer la ressource JDBC
$ASADMIN create-jdbc-resource \
  --connectionpoolid RoomPool \
  --description "Datasource pour Room Reservation" \
  jdbc/RoomDS

# Vérifier le statut
$ASADMIN list-jdbc-resources
$ASADMIN ping-connection-pool RoomPool

echo "Configuration terminée. Datasource créé : jdbc/RoomDS"

