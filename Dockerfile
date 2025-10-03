# Pagina-web-backend/Dockerfile
FROM node:18-alpine
WORKDIR /app

# Copiamos package.json primero para aprovechar cache
COPY package*.json ./

# Instala dependencias (usa npm ci si tienes package-lock.json)
RUN npm ci --only=production

# Copiamos el resto del código
COPY . .

# Puerto que tu app escucha (ajusta si tu app usa otro)
ENV PORT=3000
EXPOSE 3000

# Usar el start script de package.json (recomendado)
CMD ["npm", "start"]
# Si tu entrada es, por ejemplo, js/server.js usa: CMD ["node","js/server.js"]
