# API con despliegue automático en Azure (Docker + GitHub Actions)
 
Proyecto individual de la materia **Infraestructura y Cómputo en la Nube**.
 
API sencilla en Node.js/Express que se empaqueta en un contenedor de Docker y se despliega automáticamente en Azure cada vez que se hace push a la rama `main`.
 
El código base de la API (`index.js`) es el backend proporcionado en el curso. Sobre esa base agregué la parte de contenedores y CI/CD.
 
## Arquitectura
 
```
VS Code  ──push──▶  GitHub (main)  ──▶  GitHub Actions
                                            │
                                            ├─ docker build
                                            ├─ docker push  ──▶  Azure Container Registry (ACR)
                                            └─ deploy       ──▶  Azure Web App for Containers
                                                                        │
                                                       Postman  ◀───────┘
```
 
## Estructura del repositorio
 
| Archivo | Para qué sirve |
|---|---|
| `index.js` | La API en Express |
| `package.json` / `package-lock.json` | Dependencias del proyecto |
| `Dockerfile` | Instrucciones para construir la imagen del contenedor |
| `.dockerignore` | Archivos que no se copian a la imagen |
| `.github/workflows/deploy.yml` | Pipeline de CI/CD con GitHub Actions |
 
## Endpoints
 
### `GET /`
Mensaje de bienvenida y hora del servidor.
 
```json
{
  "mensaje": "Backend de prueba corriendo correctamente",
  "curso": "Infraestructura y Cómputo en la Nube",
  "hora_servidor": "2026-12-01T20:00:00.000Z"
}
```
 
### `GET /api/saludo/:nombre`
Saludo personalizado.
 
Ejemplo: `GET /api/saludo/Jorge`
 
```json
{
  "mensaje": "Hola, Jorge! Bienvenido a la práctica de Node.js."
}
```
 
## Correr en local con Docker
 
```bash
docker build -t back-api .
docker run -d -p 3000:3000 --name back-local back-api
```
 
Luego abrir `http://localhost:3000`.
 
## Despliegue automático (CI/CD)
 
El workflow `.github/workflows/deploy.yml` se ejecuta en cada push a `main` y hace lo siguiente:
 
1. Descarga el código del repositorio.
2. Inicia sesión en Azure Container Registry.
3. Construye la imagen de Docker y la sube al ACR con dos tags: el hash del commit y `latest`.
4. Actualiza el Azure Web App for Containers con la nueva imagen.
### Secrets necesarios en GitHub
 
En **Settings > Secrets and variables > Actions**:
 
| Secret | Valor |
|---|---|
| `ACR_LOGIN_SERVER` | Login server del registro (ej. `miregistro.azurecr.io`) |
| `ACR_USERNAME` | Usuario de las access keys del ACR |
| `ACR_PASSWORD` | Contraseña de las access keys del ACR |
| `AZURE_WEBAPP_NAME` | Nombre del Web App |
| `AZURE_WEBAPP_PUBLISH_PROFILE` | Contenido del publish profile del Web App |
 
## Tecnologías
 
Node.js 20 · Express · Docker · GitHub Actions · Azure Container Registry · Azure Web App for Containers · Postman
 