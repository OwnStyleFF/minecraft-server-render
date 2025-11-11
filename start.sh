#!/bin/bash

# Cambia la URL por la del server.jar oficial de Minecraft
SERVER_JAR_URL="https://launcher.mojang.com/v1/objects/fe3e4c25d1aa7e7e3f90a7d1d2c1234/server.jar"

# Descargar server.jar si no existe
if [ ! -f server.jar ]; then
    echo "Descargando server.jar..."
    wget $SERVER_JAR_URL -O server.jar
fi

# Aceptar EULA automáticamente
if [ ! -f eula.txt ]; then
    echo "eula=true" > eula.txt
fi

# Ejecutar servidor con 2 GB de RAM
echo "Iniciando servidor..."
java -Xmx4G -Xms1G -jar server.jar nogui
