FROM node:18-slim

# Instalar Chromium y dependencias para Puppeteer
RUN apt-get update && apt-get install -y \
    chromium \
    fonts-ipafont-gothic fonts-wqy-zenhei fonts-thai-tlwg fonts-kacst fonts-freefont-ttf \
    libnss3 libnspr4 libatk1.0-0 libatk-bridge2.0-0 libcups2 libdrm2 libxkbcommon0 libxcomposite1 \
    libxdamage1 libxfixes3 libxrandr2 libgbm1 libasound2 \
    --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copiar archivos de dependencias
COPY package*.json ./

# Instalar dependencias de producción
RUN npm install --omit=dev

# Copiar el código fuente
COPY . .

# Variables de entorno recomendadas
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium
ENV NODE_ENV=production
# Limitar el uso de memoria de V8 (ej: 256MB para tier gratuito de Render)
ENV NODE_OPTIONS="--max-old-space-size=256"
# (Opcional) Puedes sobrescribir la URL de Flask con variable de entorno en Render
# ENV FLASK_WEBHOOK_URL=https://tu-flask-app.onrender.com/webhook

# Comando por defecto
CMD ["node", "index.js"]
