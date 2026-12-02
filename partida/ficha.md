# Ficha de misión — Ferretería

| Dato | Valor |
|---|---|
| Dominio | Ferretería |
| Identificador (slug) | `ferreteria` |
| Base de datos | `ferreteria` |
| Usuario dueño de la base | `ferreteria_app` |
| Contraseña de la base | está en `compose.yaml` (misión 6: sácala de ahí) |
| Tu app a través del proxy | http://ferreteria.localhost:8665 |
| Marcador web | http://marcador.localhost:8665 |
| Registro de imágenes | `localhost:9665` |
| Rol de respaldo (misión 6) | `respaldo_ferreteria` |
| Repositorio restic (misión 6) | `respaldos/restic` (contraseña: `RESTIC_PASSWORD` en `.env`) |
| Rotación de logs (misión 8) | `max-size: 20m`, `max-file: 2` |
| Incidente del runbook (misión 8) | el disco del servidor está al 95 % |
