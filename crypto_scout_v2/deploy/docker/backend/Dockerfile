# Backend Dockerfile
FROM node:20-alpine
WORKDIR /srv
COPY package*.json ./
RUN npm ci --only=production
COPY . .
EXPOSE 5000
CMD ["node","server.js"]
