#!/bin/bash

# Check if env variables are ok
if [ -z "$WP_DB_HOST" ] || [ -z "$WP_DB_USER" ] || [ -z "$WP_DB_PWD" ] || [ -z "$WP_DB_NAME" ] || [ -z "$DOMAIN_NAME" ] || [ -z "$WP_ADMIN_USER" ] || [ -z "$WP_ADMIN_PWD" ] || [ -z "$WP_ADMIN_EMAIL" ]; then
	echo "Env variables are missing"
	exit 1
fi

# Checking if connection with MariaDB is possible
echo "Connecting with MariaDB..."
until mysqladmin ping -h mariadb -u"$WP_DB_USER" --password="$WP_DB_PWD" --silent; do
	echo "Retrying connection..."
	sleep 2
done
echo "Database is connected!"


# Move to the right directory
cd /var/www/html

# Wordpress setup through CLI
if [ ! -f wp-config.php ]; then
	echo "WP setup in progress..."
	wp core download --allow-root

	wp config create \
		--dbname=$WP_DB_NAME \
		--dbuser=$WP_DB_USER \
		--dbpass=$WP_DB_PWD \
		--dbhost=$WP_DB_HOST \
		--allow-root

	wp core install	\
        --url=$DOMAIN_NAME \
        --title="MyInception@42" \
        --admin_user=$WP_ADMIN_USER \
        --admin_password=$WP_ADMIN_PWD \
        --admin_email=$WP_ADMIN_EMAIL \
        --allow-root

	wp user create \
		"$WP_USER_NAME" \
		"$WP_USER_EMAIL" \
		--role=editor \
		--user_pass="$WP_USER_PWD" \
		--allow-root

	echo "WP setup completed"

else
	echo "WP setup already done"
fi

# Launching PHP in foreground
echo "Launching PHP in foreground"
exec /usr/sbin/php-fpm8.2 -F