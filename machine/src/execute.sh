#! /bin/bash

service apache2 start
service ssh start
service mariadb start

DB_USER="root"
DB_PASSWORD="H4u%QJ_H99"
FLAG=$(cat /tmp/flag/flag.txt)


# 1. Crear Base de Datos y tablas
mariadb -u root -e "CREATE DATABASE IF NOT EXISTS Users;"
mariadb -u root -e "CREATE DATABASE IF NOT EXISTS FLAG;"
mariadb -u root -e "USE FLAG; CREATE TABLE IF NOT EXISTS flag (flag VARCHAR(50) NOT NULL);"
mariadb -u root -e "USE FLAG; INSERT INTO flag (flag) VALUES ('$FLAG');"
mariadb -u root -e "USE Users; CREATE TABLE IF NOT EXISTS users (user VARCHAR(50) NOT NULL, pass VARCHAR(100) NOT NULL);"
mariadb -u root -e "USE Users; INSERT INTO users (user, pass) VALUES ('kent', 'Sld6WHVCSkpOeQ=='), ('mike', 'U0lmZHNURW42SQ=='), ('kane', 'aVN2NVltMkdSbw==');"

# 2. LA SOLUCIÓN AL ERROR 1130:
# Creamos el permiso para CUALQUIER host (%) con la contraseña directamente.
# Usamos mysql_native_password para que no de problemas con el handshake TLS/Socket.
mariadb -u root -e "GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' IDENTIFIED BY '$DB_PASSWORD' WITH GRANT OPTION;"
mariadb -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$DB_PASSWORD';"
mariadb -u root -e "FLUSH PRIVILEGES;"

rm /bin/sh;ln -s /bin/zsh /bin/sh 

while [ 1 == 1 ]; do

	cat -;

	sleep 1;

done;
