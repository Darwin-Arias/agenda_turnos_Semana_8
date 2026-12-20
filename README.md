# AgendaTurnos (agenda_turnos_Semana_8)

Portal web estático de información y solicitud de horas médicas (datos simulados),
servido con Nginx en Docker. Proyecto de práctica DevOps con pipeline CI/CD en GitHub Actions.

## Estructura

- `site/`: páginas del portal (`index.html`, `verificacion.html`, `styles.css`)
- `Dockerfile`: construye la imagen con Nginx
- `compose.yaml`: ejecuta el servicio en el puerto 8080 con healthcheck y límites
- `.github/workflows/ci-cd.yml`: pipeline build -> test -> deploy (simulado)

## Requisitos

Docker Desktop iniciado, Git y un navegador.

## Ejecutar en local

```bash
docker compose up -d --build
docker compose ps
```

- Portal: http://localhost:8080
- Verificación: http://localhost:8080/verificacion.html
- Ruta inexistente (debe dar 404): http://localhost:8080/ruta-inexistente.html

## Monitoreo

```bash
docker compose logs --tail 50
docker stats --no-stream
```

## Detener y limpiar

```bash
docker compose down --volumes
```

## Pipeline

- Se activa con push a `main`, pull request hacia `main` y ejecución manual.
- `build`: valida archivos y compose, construye la imagen.
- `test`: revisa contenido y comprueba 200, 200 y 404 en las rutas.
- `deploy`: solo en `main`; levanta con Compose, verifica y guarda evidencias.
