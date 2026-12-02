# Despliegue automático de una API en Azure

Proyecto individual para la materia de **Infraestructura y Cómputo en la Nube** (Universidad Anáhuac Mayab).

El objetivo del proyecto es que cada cambio que hago en el código y subo a la rama `main` se despliegue automáticamente en Azure, sin necesidad de entrar al portal ni configurar nada de forma manual.

## Contenido del repositorio

La API es el backend en Express proporcionado en el curso, con dos endpoints básicos. Sobre esa base agregué lo necesario para empaquetarla en un contenedor y automatizar el despliegue:

- **Dockerfile:** instrucciones para construir la imagen de Docker de la API.
- **.dockerignore:** evita que se copien archivos innecesarios a la imagen.
- **.github/workflows/deploy.yml:** workflow de GitHub Actions que realiza el despliegue.

## Funcionamiento

Cada vez que se hace push a `main`, GitHub Actions:

1. Construye la imagen de Docker de la API.
2. La sube a Azure Container Registry.
3. Actualiza el Azure Web App for Containers con la nueva imagen.

En un par de minutos el cambio queda disponible en línea y se puede probar desde Postman.

## Endpoints

- `GET /` devuelve un mensaje de bienvenida y la hora del servidor.
- `GET /api/saludo/:nombre` devuelve un saludo personalizado. Por ejemplo: `/api/saludo/Jorge`.

## Ejecución local

Con Docker instalado:

```bash
docker build -t back-api .
docker run -d -p 3000:3000 back-api
```

La API queda disponible en `http://localhost:3000`.

## Configuración en GitHub

Para que el workflow funcione, el repositorio necesita los siguientes secrets (en Settings > Secrets and variables > Actions):

- `ACR_LOGIN_SERVER`, `ACR_USERNAME` y `ACR_PASSWORD`, obtenidos de las Access keys del Container Registry.
- `AZURE_WEBAPP_NAME`, el nombre del Web App.
- `AZURE_WEBAPP_PUBLISH_PROFILE`, el contenido del publish profile descargado desde el Web App.

---

Jorge Arauz