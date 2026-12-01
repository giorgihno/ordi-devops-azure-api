# Imagen base ligera de Node.js
FROM node:20-alpine

# Carpeta de trabajo dentro del contenedor
WORKDIR /app

COPY package*.json ./

# dependencias de produccion
RUN npm ci --omit=dev

# Se copia el resto del codigo
COPY . .

# Variables de entorno y puerto que expone la API
ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000

# Comando para arrancar la API
CMD ["node", "index.js"]
