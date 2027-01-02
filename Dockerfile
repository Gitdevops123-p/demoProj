FROM httpd:alpine
RUN sudo apk add --no-cache curl
COPY index.html /usr/local/apache2/htdocs/
