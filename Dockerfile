# Imagen base de Node.js
FROM node:18

# Carpeta de trabajo en el contenedor
WORKDIR /app

# Copiar primero los archivos de dependencias
COPY package*.json ./

# Instalar dependencias
RUN npm install --only=production

# Copiar el resto del código fuente
COPY . .

# Exponer el puerto
EXPOSE 3000

# Comando de inicio
CMD ["npm", "start"]


