# ---- Build stage: compile the Vite/React app ----
FROM node:22-alpine AS build
WORKDIR /app

# Install dependencies first so this layer is cached between code changes
COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# ---- Runtime stage: serve the static files with nginx ----
# Unprivileged variant runs as the non-root "nginx" user (UID 101), so the
# listen port must be above 1024.
FROM nginxinc/nginx-unprivileged:1.27-alpine

# Many platforms (Render, Railway, Cloud Run, Fly...) tell the container which
# port to listen on via $PORT. The nginx image substitutes env vars into
# /etc/nginx/templates/*.template at startup.
ENV PORT=8080
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]
