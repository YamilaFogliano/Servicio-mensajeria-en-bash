
#!/bin/bash

#--------------------------------------------------------------------------------------------------------------------------------
#Algoritmo: Este script realiza un reporte diario de la cantidad de mensajes enviados y recibidos entre determinados usuarios. 
# Cada dia a las 23 59 pm el script mediante Cron realiza un analisis en base a la cantidad de mensajes intercambiados 
# y vuelca el reporte en la carpeta /home/unahur/tic_ejemplos/mensajes/
#
#---------------------------------------------------------------------------------------------------------------------------------

#Genera un reporte diario de actividad de mensajería (UNAHUR) directorio de destino: /home/unahur/tic_ejemplos/manesjes.

DIR_MENSAJES="/home/unahur/tic_ejemplos/mensajes"

FECHA_ARCHIVO=$(date +%d%m%Y)
FECHA_REPORTE=$(date +%d/%m/%Y)
REPORT_FILE="${DIR_MENSAJES}/reporte_${FECHA_ARCHIVO}.txt"

TEMP_FILE=$(mktemp)

for file in "${DIR_MENSAJES}/de_"*"_para_"*"_${FECHA_ARCHIVO}_"*.txt; do

    [ ! -e "$file" ] && continue

    filename=$(basename "$file")

    SENDER=$(echo "$filename" | cut -d '_' -f 2)
    RECIPIENT=$(echo "$filename" | cut -d '_' -f 4)

    echo "$SENDER $RECIPIENT" >> "$TEMP_FILE"
done

AWK_SCRIPT='
{
    sent_count[$1]++
    received_count[$2]++
    users[$1]=1; users[$2]=1
}
END {
    for (user in users) {
        sent = (user in sent_count) ? sent_count[user] : 0
        received = (user in received_count) ? received_count[user] : 0

        printf "%s: %d enviados, %d recibidos\n", user, sent, received
    }
}'

echo "Reporte del ${FECHA_REPORTE}" > "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

cat "$TEMP_FILE" | awk "$AWK_SCRIPT" | sort >> "$REPORT_FILE"

rm -f "$TEMP_FILE"
