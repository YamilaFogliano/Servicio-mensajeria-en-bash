
#!/bin/bash

#---------------------------------------------------------------------------------------------------------------------------------------------------------
#Algoritmo: Este Script permite la notificacion o aviso de mensaje previamente inicializado.
#---------------------------------------------------------------------------------------------------------------------------------------------------------


RUTA="/home/unahur/tic_ejemplos/mensajes" #directorio donde se guardan los mensajes

USUARIO=$(whoami)  #nombre del ususario que ejecuta el script

LOG="$RUTA/${USUARIO}_log.txt"  #archivo de log personal donde estaran los avisos de mensajes

PIDFILE="/tmp/notificador_${USUARIO}.pid"  #archivo donde guardamos el PID del proceso para poder detenerlo o ver su estado

INTERVALO=30

start() {

        if [ -f "$PIDFILE" ]; then

                echo "EL NOTIFICADOR SE ESTA EJECUTANDO (PID $(cat "$PIDFILE"))."               #SI EXISTE EL ARCHIVO PID ASUME QUE YA ESTA EJECUTANDO EL DEMONIO Y MUESTRA EL PID

                return 1

        fi


        echo "INICIANDO NOTIFICADOR PARA $USUARIO"


        mkdir -p "$RUTA"  #CREA CARPETA DE MENSAJES EVITANDO ERRORES SI EXISTEN

        mkdir -p "$RUTA/leidos_${USUARIO}"  #CREA LA CARPETA DONDE SE VAN A GUARDAR LOS MENSAJES YA LEIDOS


        (
          while true; do

              for msg in "$RUTA"/de_*_para_"$USUARIO"_*.txt; #RECORRE LOS ARCHIVOS QUE SIGUEN EL PATRON DEL MENSAJE DIRIGIDO AL USUARIO

         do

                [ -e "$msg" ] || continue       #SI NO EXISTE EL ARCHIVO INDICADO EN $MSG, SALTA A LA SIGUIENTE ITERACION DEL BUCLE

                FECHA=$(date +"[%Y-%M-%D %H:%M:%S]") #FECHA LEGIBLE PARA EL LOG

                REMITENTE=$(basename "$msg" | cut -d'_' -f2)  #EXTRAEMOS EL NOMBRE DEL REMITENTE DESDE EL NOMBRE DEL ARCHIVO

                echo "$FECHA Nuevo Mensaje de $REMITENTE: $(basename "$msg")" | tee -a "$LOG"  #MUESTRA POR CONSOLA Y GUARDA EN EL LOG UN AVISO DE NUEVO MENSAJE

                echo "Contenido:" >> "$LOG"  #ADJUNTA EL CONTENIDO DEL MENSAJE AL LOG

                cat "$msg" >> "$LOG"

                echo "................." >>"$LOG"

                mv "$msg" "$RUTA/leidos_${USUARIO}/" 2>/dev/null || #movemos el archivo a la carpeta leidos para que no se vuelva a procesar

                        {

                                mkdir -p "$RUTA/leidos_${USUARIO}"  #si por alguna razon falla el move, creamos la carpeta y lo reintentamos

                                mv "$msg" "$RUTA/leidos_${USUARIO}/" 2>/dev/null || echo "No se pudo mover $msg" >> "$LOG"

                        }
                        done

                        sleep "$INTERVALO"

                        done

        ) &


        echo $! > "$PIDFILE"
        echo "NOTIFICADOR INICIADO (PID $(cat "$PIDFILE"))."  #GUARDA EL PID DEL PROCESO BACKGROUND RECIEN CREADO PARA CONTROL POSTERIOR

}

        stop() {                #FUNCION PARA DETENER EL DEMONIO

                if [ ! -f "$PIDFILE" ]; then            #SI NO EXISTE EL ARCHIVO PID SUPONEMOS QUE NO ESTA EN EJECUCION

                        echo "EL NOTIFICADOR NO ESTA EN EJECUCION."
                        return 1

                fi

        PID=$(cat "$PIDFILE")

                if kill "$PID" 2>/dev/null; then        #INTENTAMOS MATAR EL PROCESO

                        sleep 1                         #ESPERAMOS UN INSTANTE PARA QUE SE CIERRE

                        rm -f "$PIDFILE"                #BORRAMOS EL ARCHIVO PID

                        echo "NOTIFICADOR DETENIDO."

                else

                        echo "NO SE PUDO DETENER EL PROCESO $PID. YA TERMINO?"

                        rm -f "$PIDFILE"

                fi

                }



        status() {

                if [ -f "$PIDFILE" ]; then

                PID=$(cat "$PIDFILE")

                        if ps -p "$PID" > /dev/null 2>&1; then    #VERIFICAMOS SI EL PROCESO SIGUE EXISTIENDO

                                echo "EL NOTIFICADOR ESTA ACTIVO (PID $PID)."

                        else

                                echo  "HAY UN  ARCHIVO PID ($PIDFILE) PERO EL PROCESO $PID NO EXISTE."

                        fi

                else

                        echo "EL NOTIFICADOR NO ESTA EN EJECUCION."

                fi

        }



        case "$1" in

                start) start ;;

                stop) stop ;;

                status) status ;;*)

                echo "USO: $0 {start|stop|status}" ;;

        esac
