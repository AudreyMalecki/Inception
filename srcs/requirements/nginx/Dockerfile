FROM debian:bookworm

RUN apt update -y
RUN apt upgrade -y
RUN apt install --yes nginx
RUN mkdir -p /etc/nginx/ssl
RUN apt install openssl -y
RUN openssl req -x509 -nodes -out /etc/nginx/ssl/inception.crt -keyout /etc/nginx/ssl/inception.key -subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=audmalec.42.fr/UID=login"

COPY conf/nginx.conf etc/nginx/conf.d/

EXPOSE 443

ENTRYPOINT ["nginx"]
CMD ["-g", "daemon off;"]