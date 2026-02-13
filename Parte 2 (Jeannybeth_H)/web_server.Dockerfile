# Servidor web estatico
FROM nginx:alpine
VOLUME /tmp
COPY static-html-directory /usr/share/nginx/html
EXPOSE 80
LABEL version "1.0"
CMD ["nginx", "-g", "daemon off"]