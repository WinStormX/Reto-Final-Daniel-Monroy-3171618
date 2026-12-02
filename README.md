# Operación Go-Live — Ferretería

Reto final del bootcamp de implantación. Este repositorio contiene la entrega completa del
dominio **Ferretería**: entorno Docker, API FastAPI, interfaz web, marcador, evidencias y
documentación del despliegue.

| Dato | Valor |
|---|---|
| Autor | Daniel Monroy — 3171618 |
| Dominio | Ferretería |
| Slug | `ferreteria` |
| Aplicación | <http://ferreteria.localhost:8665> |
| Marcador | <http://marcador.localhost:8665> |
| Registro local | `localhost:9665` |
| Imagen | `localhost:9665/ferreteria:1.0.0` |
| Resultado | 9/9 misiones · 1100 XP · Guardián del Go-Live |

---

## Contenido del repositorio

| Ruta | Descripción |
|---|---|
| `partida/app/app/main.py` | API FastAPI adaptada a Ferretería (`/api/productos` + endpoints heredados). |
| `partida/app/static/index.html` | Interfaz web propia: formulario y tabla de productos. |
| `partida/Dockerfile` | Imagen construida desde el código local. |
| `partida/compose.yaml` | Servicios `db`, `app`, `proxy` y `registro`. |
| `partida/caddy/Caddyfile` | Publicación de `ferreteria.localhost` y `marcador.localhost`. |
| `partida/migraciones/` | Migración `002_productos.sql`. |
| `partida/marcador/` | Marcador con iconos SVG y su estado. |
| `partida/evidencias/` | Capturas y salidas de las pruebas realizadas. |
| `partida/bitacora.md` | Bitácora de las misiones. |
| `partida/ficha.md` | Datos del entorno (puertos, base, usuario). |
| `partida/runbook.md` | Procedimientos operativos y de recuperación. |
| `misiones/` | Enunciados de las 9 misiones. |
| `plantilla/` | Plantilla base del reto. |
| `informe-ferreteria.md` | Informe final con sello de integridad. |
| `rubrica-evaluacion.md` | Rúbrica de evaluación. |

---

## Requisitos

- Docker con Compose v2.
- Unos 4 GB de RAM libres.
- `curl` para las comprobaciones.
- Imagen base `reto-base:1` disponible localmente.

---

## Puesta en marcha

Desde la raíz del repositorio:

```bash
cd partida
cp .env.example .env      # ajusta POSTGRES_PASSWORD y RESTIC_PASSWORD
docker compose up -d --build
docker compose ps
```

La aplicación queda disponible en:

- Interfaz web: <http://ferreteria.localhost:8665>
- Marcador: <http://marcador.localhost:8665>
- Healthcheck: <http://ferreteria.localhost:8665/api/health>

> En Windows con Git Bash, si el navegador no resuelve `*.localhost`, añade la resolución
> manual con `--resolve` en `curl` o usa `127.0.0.1` con la cabecera `Host` correspondiente.

---

## API

| Método | Ruta | Descripción |
|---|---|---|
| `GET` | `/api/health` | Estado del servicio y versión. |
| `GET` | `/api/version` | Versión desplegada. |
| `GET` | `/api/productos` | Lista el catálogo de productos. |
| `POST` | `/api/productos` | Crea un producto. Devuelve `201` o `409` si el código existe. |
| `GET` | `/api/libros` | Endpoint heredado, se conserva por compatibilidad. |
| `POST` | `/api/libros` | Endpoint heredado, se conserva por compatibilidad. |

Ejemplo de creación de producto:

```bash
curl -X POST http://ferreteria.localhost:8665/api/productos \
  -H "Content-Type: application/json" \
  -d '{"codigo":"FER-007","nombre":"Llave inglesa 10 pulgadas","categoria":"Herramienta manual","precio":39900,"stock":15}'
```

Tabla `productos`: `codigo`, `nombre`, `categoria`, `precio`, `stock`.

---

## Verificación del reto

Desde la raíz del repositorio:

```bash
MSYS_NO_PATHCONV=1 bash ./reto verificar
```

Resultado obtenido:

```text
1. Reconocimiento              OK
2. Datos del dominio           OK
3. Liberación                  OK
4. Dominio y proxy             OK
5. Configuración y pruebas     OK
6. Seguridad y respaldo        OK
7. Despliegue con rollback     OK
8. Mantenimiento               OK
9. Jefe final                  OK

Nivel: Guardián del Go-Live   XP: 1100
```

---

## Evidencias

| Archivo | Contenido |
|---|---|
| `partida/evidencias/interfaz-ferreteria.png` | Interfaz de Ferretería con productos reales. |
| `partida/evidencias/marcador-iconos.png` | Marcador con iconos SVG (sin emojis). |
| `partida/evidencias/smoke.txt` | Resultado de la prueba de humo. |
| `partida/evidencias/rollback-1.0.1.txt` | Prueba de despliegue y rollback. |
| `partida/evidencias/auditoria.txt` | Auditoría de dependencias. |
| `partida/evidencias/requisitos.txt` | Revisión de requisitos. |

---

## Respaldo y restauración

El entorno usa `restic` sobre un repositorio local. Las credenciales y el propio repositorio
de respaldo **no se incluyen** en este repositorio público: se definen en `partida/.env`.

```bash
# Generar un volcado y respaldarlo (desde la raíz)
docker compose -f partida/compose.yaml exec -T db \
  pg_dump -U ferreteria_app ferreteria > partida/ferreteria.dump
restic -r partida/respaldos/restic backup partida/ferreteria.dump
restic -r partida/respaldos/restic snapshots
```

Consulta `partida/runbook.md` para el procedimiento completo.

---

## Seguridad

No se suben a GitHub:

- `partida/.env` (contraseñas de PostgreSQL y restic).
- `partida/.reto/` (estado local del juego).
- `partida/respaldos/` (repositorio restic con claves).

Se incluye `partida/.env.example` con valores de ejemplo para reproducir el entorno.

---

## Informe

El informe final está en [`informe-ferreteria.md`](informe-ferreteria.md) y conserva su sello
de integridad. Su copia previa está en `informe-ferreteria.md.bak`.

Para comprobar el sello:

```bash
bash ./reto sello informe-ferreteria.md
```
