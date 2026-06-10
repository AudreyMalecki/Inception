FROM debian:bookworm

RUN apt update -y
RUN apt upgrade -y

# Install php
RUN apt install php-fpm php-mysql php-gd php-curl php-mbstring php-xml php-zip php-exif mariadb-client -y
COPY conf/www.conf etc/php/8.2/fpm/pool.d/www.conf

# Install wordpress
RUN apt install curl -y
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
RUN chmod +x wp-cli.phar
RUN mv wp-cli.phar /usr/local/bin/wp

# Give permissions to folder for nginx to be allowed to write on it
RUN mkdir -p /var/www/html
RUN chown -R www-data:www-data /var/www/html
RUN chmod -R 755 /var/www/html

# Copy config file and starter script
COPY tools/init_wp.sh /
RUN	chmod +x /init_wp.sh

EXPOSE 9000

ENTRYPOINT ["/init_wp.sh"]