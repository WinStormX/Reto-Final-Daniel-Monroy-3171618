# Runbook de operación — Ferretería

## Síntoma

La alerta indica que el disco del servidor de Ferretería está al 95 % de capacidad. La app puede seguir respondiendo, pero los logs de Docker y los archivos temporales podrían agotar el espacio y provocar que PostgreSQL deje de escribir o que el contenedor app se reinicie.

## Verificación

Entrar por SSH al servidor y ejecutar `df -h` para confirmar el porcentaje y la partición afectada. Revisar el tamaño de los logs con `docker system df` y `du -sh /var/lib/docker/containers`. Comprobar `docker compose ps` para confirmar que app y db siguen arriba y consultar `http://ferreteria.localhost:8665/api/health`, que debe responder `status: ok`.

## Acciones

1. Identificar los archivos que más espacio consumen con `du -xh /var/lib/docker | sort -h | tail`.
2. Rotar o eliminar logs antiguos de los contenedores y ejecutar `docker system prune` solo para recursos sin uso.
3. Verificar que la rotación de logs de la app esté activa con `max-size: 20m` y `max-file: 2`.
4. Si el volumen de datos de PostgreSQL creció, programar una limpieza de datos históricos con el equipo funcional y respaldar antes de borrar.
5. Ampliar el disco del servidor si el uso sigue por encima del 80 % tras la limpieza.

## Escalamiento

Si el disco llega al 98 % o la base de datos rechaza escrituras, escalar de inmediato al administrador de infraestructura y al líder técnico de Ferretería. Si hay riesgo de perder datos, detener la app, ejecutar un respaldo restic y notificar al responsable del servicio antes de cualquier cambio mayor.

## Cierre

Confirmar con `df -h` que el uso bajó del 80 %, validar `/api/health` y el listado de productos, y registrar en la bitácora la causa, las acciones realizadas y el tiempo de recuperación. Programar una revisión semanal del disco y de la rotación de logs para evitar que el incidente se repita.
