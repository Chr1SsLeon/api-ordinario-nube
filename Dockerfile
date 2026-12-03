# Imagen base: Node.js LTS sobre Alpine Linux (ligera y segura)
FROM node:24-alpine

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Modo producción
ENV NODE_ENV=production
ENV PORT=3000

# Copiar primero los manifiestos para aprovechar la caché de capas de Docker
COPY package*.json ./

# Instalar solo las dependencias de producción, exactamente como en package-lock.json
RUN npm ci --omit=dev && npm cache clean --force

# Copiar el código fuente de la aplicación
COPY . .

# Puerto en el que escucha la API
EXPOSE 3000

# Ejecutar con un usuario sin privilegios
USER node

# Comando de arranque
CMD ["node", "index.js"]
