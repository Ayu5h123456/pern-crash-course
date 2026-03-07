
FROM node:18-alpine AS frontend-build
WORKDIR /app/frontend
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ .
RUN npm run build

FROM node:18-alpine AS backend-build
WORKDIR /app
COPY package*.json ./
RUN npm install

COPY backend/ ./backend

COPY --from=frontend-build /app/frontend/dist ./backend/frontend/dist


WORKDIR /app/backend


EXPOSE 3000


ENV NODE_ENV=production


CMD ["node", "server.js"]
