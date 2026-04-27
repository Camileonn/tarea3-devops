FROM node:18-alpine
WORKDIR /usr/src/app
# Se copia el package.json para aprovechar el caché de capas en Docker
COPY src/package*.json ./
RUN npm install
# Se copia el resto del código
COPY src/ .
EXPOSE 8080
CMD [ "npm", "start" ]
