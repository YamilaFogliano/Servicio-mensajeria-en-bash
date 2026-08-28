Servicio de mensajería en Bash:

Este proyecto aborda la necesidad de  establecer un sistema de mensajería temporal interno entre usuarios del sistema Alysa, desarrollado exclusivamente con scripts de Bash.  
Toda la funcionalidad se centrará en la carpeta /home/unahur/tic_ejemplos/mensajes. La solución se articula en tres scripts interconectados.  

Primero, enviar_mensaje.sh gestiona la creación de mensajes: el script le pedirá al usuario el nombre del destinatario y el texto del mensaje y posteriormente creará un archivo de texto plano en la carpeta compartida. Este archivo tendrá un formato que incluye remitente,  destinatario y una marca de tiempo detallada:  

de_<remitente>_para_<destinatario>_DDMMYYYY_HHMMSS.txt.  

Tras la creación del archivo, el script confirmará el envío en pantalla.  

El segundo script se llama notificador.sh, el cuál operará como un demonio , ejecutándose  en background para simular un servicio activo de notificaciones. Este demonio revisará  repetidamente (por ejemplo, cada 10 segundos) si existen nuevos mensajes dirigidos al  usuario actual. Si encuentra mensajes entrantes, los mostrará por consola o los registrará  en un log personal, mostrando el remitente y la marca de tiempo del mensaje. La administración de este demonio se realizará a través de parámetros de control: 
./notificador.sh start para iniciarlo, 
./notificador.sh stop para detenerlo, 
y ./notificador.sh status para verificar su ejecución, recomendándose el uso de un archivo .pid para  seguimiento del proceso.  

Finalmente, el script reporte_diario.sh se encargará de la generación automática de estadísticas: este script será programado para ejecutarse diariamente (por ejemplo, a las  23:59) mediante cron. Su función es calcular y registrar la cantidad de mensajes enviados y  recibidos por cada usuario, guardando el informe resultante con el formato  /home/unahur/tic_ejemplos/mensajes/reporte_DDMMYYYY.txt. 

✔ Envío de mensajes exitoso (enviar_mensaje.sh): La creación de este script permite el  envío, formateo  y recepción de mensajes por parte de usuarios identificados. Logra emitir en pantalla todo el proceso desde el inicio (ejecución del script) hasta el final (recepción del mensaje por parte del emisor al destinatario). 

✔ Implementación del Demonio (notificador.sh): La creación de este script como un demonio controlado por un archivo .pid resolvió el requisito de simular un servicio activo en background. Esto proporcionó un mecanismo eficaz y estandarizado para el control de procesos (start, stop, status). 

✔ Automatización de tareas (reporte_diario.sh): La configuración mediante crontab -e demostró el manejo de la programación temporizada, un proceso fundamental en la administración de estos sistemas, asegurando la ejecución diaria y autónoma del reporte anteriormente configurado. 

✔ El uso avanzado de la herramienta awk en el script de reporte permitió realizar un análisis estadístico de manera eficiente, extrayendo y agregando datos a partir de metadatos 
incrustados en los nombres de archivo. 
En un entorno donde el sistema de mensajería principal de la UNAHUR había fallado, esta solución temporal, sencilla y de bajo costo demuestra la utilidad y eficiencia de Bash como una herramienta esencial para la rápida resolución de problemas de infraestructura en entornos académicos y empresariales.
