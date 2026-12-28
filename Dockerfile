# Build stage
FROM node:26.15.1-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json ./
# postinstall 의 patch-package 가 읽는 패치. npm ci 전에 있어야 한다.
COPY patches ./patches
RUN npm ci --include=dev
COPY . .
RUN npm run build

# Serve stage
FROM nginx:1.31.11-alpine
COPY --from=builder /app/out /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
