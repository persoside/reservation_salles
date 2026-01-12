#!/bin/bash
# Script de configuration du datasource MySQL pour Payara
# Usage: ./payara-datasource-mysql.sh
# 
# IMPORTANT: Modifiez les valeurs suivantes selon votre configuration :
# - localhost:3306 : adresse et port de votre serveur MySQL
# - room_reservation : nom de votre base de données
# - roomuser : nom d'utilisateur MySQL
# - roompass : mot de passe MySQL

ASADMIN="${PAYARA_HOME}/bin/asadmin"

# Supprimer le pool et la ressource existants s'ils existent
$ASADMIN delete-jdbc-resource jdbc/RoomDS 2>/dev/null
$ASADMIN delete-jdbc-connection-pool RoomPool 2>/dev/null

# Créer le pool de connexions JDBC
$ASADMIN create-jdbc-connection-pool \
  --datasourceclassname com.mysql.cj.jdbc.MysqlDataSource \
  --restype javax.sql.DataSource \
  --property user=roomuser:password=roompass:serverName=localhost:portNumber=3306:databaseName=room_reservation:useSSL=false:serverTimezone=UTC:characterEncoding=UTF-8 \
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

