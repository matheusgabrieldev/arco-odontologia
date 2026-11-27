# Etapa 1: monta a pasta deploy/ a partir do wireframe (mesmo script usado para publicar)
FROM python:3.12-alpine AS build
WORKDIR /app
COPY build-deploy.py ./
COPY wireframe ./wireframe
COPY design-system ./design-system
RUN python build-deploy.py

# Etapa 2: serve o site estático com o nginx
FROM nginx:1.27-alpine
COPY --from=build /app/deploy /usr/share/nginx/html
EXPOSE 80
