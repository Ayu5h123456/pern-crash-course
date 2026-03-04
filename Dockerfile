# multi-stage Dockerfile for PERN stack project

# ---------- build frontend ----------
FROM node:18-alpine AS frontend-build
WORKDIR /app/frontend
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ .
RUN npm run build

# ---------- build backend ----------
FROM node:18-alpine AS backend-build
WORKDIR /app
COPY package*.json ./
RUN npm install

# copy backend source
COPY backend/ ./backend
# copy built frontend assets into backend for serving
COPY --from=frontend-build /app/frontend/dist ./backend/frontend/dist

# set working directory to backend for runtime
WORKDIR /app/backend

# expose port
EXPOSE 3000

# production environment
ENV NODE_ENV=production

# start the server
CMD ["node", "server.js"]
