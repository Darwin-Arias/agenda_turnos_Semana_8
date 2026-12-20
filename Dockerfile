# Imagen base: Nginx liviano para servir contenido estático
FROM nginx:1.27-alpine

# Se copia solo el sitio estático a la carpeta que Nginx publica
COPY site/ /usr/share/nginx/html/

# Nginx escucha en el puerto 80 dentro del contenedor
EXPOSE 80
