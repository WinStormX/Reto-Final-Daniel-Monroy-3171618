# Informe Operación Go-Live — Ferretería

- Slug: `ferreteria`
- Inicio: 2026-12-02 13:20 · Informe: 2026-12-02 15:17
- XP: 1100 · Nivel: Guardián del Go-Live
- RTO del jefe: 0 min 51 s
- Huella de la base: 61b99680d926f8e6
- Volumen de datos creado: 2026-12-02T18:36:41Z

| # | Misión | Semana | Superada | Pistas |
|---|---|---|---|---|
| 1 | Reconocimiento | S1 | 2026-12-02 14:55 | 0 |
| 2 | Datos del dominio | S2 | 2026-12-02 14:56 | 0 |
| 3 | Liberación | S4 | 2026-12-02 14:58 | 0 |
| 4 | Dominio y proxy | S3 | 2026-12-02 14:58 | 0 |
| 5 | Configuración y pruebas | S5 | 2026-12-02 14:58 | 0 |
| 6 | Seguridad y respaldo | S6 | 2026-12-02 15:03 | 0 |
| 7 | Despliegue con rollback | S7 | 2026-12-02 15:05 | 0 |
| 8 | Mantenimiento | S8 | 2026-12-02 15:08 | 0 |
| 9 | Jefe final | S1-S8 | 2026-12-02 15:11 | 0 |

## Insignias

- 🛰️ Explorador
- 🧬 Arquitecto de datos
- 📦 Liberador
- 🌐 Domador de DNS
- 🩺 Médico de guardia
- 🔐 Guardián de secretos
- ⏪ Viajero en el tiempo
- 🧰 Mecánico
- 👾 Matajefes
- 🎯 Francotirador (3 misiones sin pistas)
- ⚡ Relámpago (jefe en menos de 10 min)
- 🔎 Auditor (auditoría de dependencias)
- 📓 Cronista (bitácora completa)

## Bitácora — Ferretería

Escribe en cada sección al menos 15 palabras **tuyas** sobre lo que hiciste, con datos de tu
dominio. Las líneas que empiezan con `>` son la guía y no cuentan. `./reto verificar` no da
por superada una misión con su sección vacía.

### Misión 1 — Reconocimiento

Ejecuté verificar-requisitos.sh en la máquina Windows con Docker Desktop desde Git Bash. Detectó 12 procesadores, 7915 MB de RAM, 79 GB libres, arquitectura x86_64, Docker 29.5.3 y los puertos 80/443 libres. Solo marcó NO CUMPLE el sistema operativo porque Git Bash no expone /etc/os-release, no porque el hardware sea insuficiente. Para la ferretería en temporada alta el recurso más justo sería la RAM: PostgreSQL, Caddy y la app comparten 7,9 GB, así que limitaría réplicas y vigilaría el consumo.

### Misión 2 — Datos del dominio

Creé la migración 002_productos.sql con la tabla productos, entidad central de la ferretería porque allí se concentra el catálogo que se consulta y se vende. Incluye código único, nombre, categoría, precio y stock, sin llaves foráneas hacia libros, y seis filas sintéticas de herramientas. La validé ejecutándola en una base vacía reto_prueba: no dio errores y quedaron exactamente seis registros. En una migración real compararía el conteo y un checksum antes y después, y revisaría que las secuencias de identificadores continúen sin colisiones.

### Misión 3 — Liberación

La trampa estaba en .env: POSTGRES_HOST apuntaba a localhost, pero dentro de la red de Compose la base se llama db, así que la app no habría encontrado PostgreSQL. La diagnostiqué leyendo compose.yaml y las pistas, y la corregí antes de construir. También confirmé que el Dockerfile parte de reto-base:1 y copia migraciones/ a ./migrations/, la ruta que lee la aplicación. Construí ferreteria:1.0.0, la app aplicó 001_libros y 002_productos, /api/version respondió 1.0.0 y la tabla productos quedó con seis filas.

### Misión 4 — Dominio y proxy

El Caddyfile enviaba el tráfico a aplicacion:8000, un servicio que no existe en compose.yaml; por eso el proxy respondía con error. Comparé con el bloque del marcador y corregí el upstream a app:8000, el nombre real del servicio y su puerto EXPOSE. Recargué Caddy sin reiniciar y comprobé con curl --resolve que /api/health devuelve status ok y versión 1.0.0. En producción usaría ferreteria.example.com con un registro DNS A hacia la IP pública y otro CNAME para www, dejando que Caddy gestione HTTPS.

### Misión 5 — Configuración y pruebas

El contenedor no estaba sano porque compose.yaml deshabilitaba el healthcheck con disable: true. Quité esa línea para heredar el HEALTHCHECK de la imagen, que consulta /api/health con Python y confirma también la conexión a PostgreSQL. Tras recrear el contenedor quedó en estado healthy. Ejecuté la prueba de humo contra http://ferreteria.localhost:8665 con curl --resolve y pasaron las seis comprobaciones, incluida la versión 1.0.0. Para la ferretería agregaría una prueba que consulte el catálogo de productos y valide que el stock nunca sea negativo.

### Misión 6 — Seguridad y respaldo

Moví la contraseña de PostgreSQL desde compose.yaml hacia .env, que no se versiona, y dejé Compose usando ${POSTGRES_PASSWORD} tanto en la base como en DATABASE_URL. Creé el rol respaldo_ferreteria con LOGIN, sin superusuario y con SELECT sobre tablas y secuencias, pero sin INSERT, para que un respaldo comprometido no pueda alterar la ferretería. Inicialicé el repositorio restic en respaldos/restic con la RESTIC_PASSWORD de .env y guardé un pg_dump comprimido mediante stdin, obteniendo la instantánea 7588db0f. Programaría un respaldo diario automático y conservaría siete copias diarias más cuatro semanales.

### Misión 7 — Despliegue con rollback

Publiqué ferreteria:1.0.0 en el registro localhost:9665 y después construí y publiqué la 1.0.1 con la migración 003 de la entrega. Al desplegarla, la app terminó con código 3 porque la 003 intenta ALTER TABLE autores y esa tabla no existe en el dominio Ferretería; la transacción revirtió y dejó la base intacta. Hice rollback cambiando APP_VERSION a 1.0.0, eliminando el archivo 003 de migraciones y recreando el contenedor desde el registro. Tardé cerca de un minuto en volver; la próxima vez usaría un script de despliegue que valide la salud y retroceda automáticamente a la etiqueta anterior.

### Misión 8 — Mantenimiento

Configuré el servicio app con el driver json-file, max-size de 20m y max-file de 2, así que cada contenedor conserva como máximo unos 40 MB de logs y no puede llenar el disco del servidor de Ferretería. Verifiqué los valores con docker inspect tras recrear el contenedor. También escribí el runbook para el incidente del disco al 95 %, con síntoma, verificación, acciones, escalamiento y cierre. Cada semana programaría una revisión de espacio con df -h, la rotación de logs, el estado healthy de app y db, y una prueba de restauración del respaldo restic.

### Misión 9 — Jefe final

Invoqué al jefe y confirmé que truncó todas las tablas: libros y productos quedaron en cero. Detuve la app, restauré la instantánea restic más reciente con pg_restore --clean --if-exists usando el usuario dueño ferreteria_app y volví a arrancar el contenedor. La restauración tardó 40 segundos y el RTO hasta la verificación completa fue de 51 segundos, muy por debajo de los diez minutos, y la huella de la base coincidió con la anterior al ataque. Si el respaldo fuera de ayer habría perdido el libro creado por la prueba de humo y cualquier venta del día; por eso mantendría respaldos diarios, uno antes de cada despliegue y pruebas de restauración mensuales.

Sello: 217531c60685f978bc1470b549714610
