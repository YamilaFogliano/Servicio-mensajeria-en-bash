#!/bin/bash

#---------------------------------------------------------------------------------------
#Algoritmo: Este Script permite el envio de un mensaje.
#---------------------------------------------------------------------------------------

RUTA="/home/unahur/tic_ejemplos/mensajes"
#Carpeta donde se guardan los mensajes


mkdir -p "$RUTA"
#verifica que exista la carpeta, en caso contrario la crea


REMITENTE=$(whoami)
#WHOAMI indica cual es el usuario logueado actualmente

read -p "Ingrese destinatario: " DESTINATARIO

read -p "Ingrese mensaje: " MENSAJE


FECHA=$(date +"%d%m%Y_%H%M%S")

ARCHIVO="$RUTA/de_${REMITENTE}_para_${DESTINATARIO}_${FECHA}.txt"

echo "$MENSAJE" > "$ARCHIVO"

echo "Mensaje enviado a $DESTINATARIO."
