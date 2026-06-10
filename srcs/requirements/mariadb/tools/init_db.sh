#!/bin/bash

# Stop script if any error
set -e

# Check if env variables are ok
if [ -z "$DB_ROOT_PWD" ] || [ -z "$DB_NAME" ] || [ -z "$DB_USER" ] || [ -z "$DB_USER_PWD" ]; then
	echo "Env variables are missing"
	exit 1
fi

# Start MariaDB in background with no network connection
echo "Starting MariaDB in background"
mysqld_safe --skip-networking &

# Keep PID if needed later, $! = save the last PID launched
MYSQL_PID=$!

# Wait MariaDB to be ready
echo "Waiting MariaDB to be ready"
until mysqladmin ping --silent; do
	sleep 1
done

# Script in sql to initialize
echo "Creating database"
mysql -uroot -p"${DB_ROOT_PWD}" <<EOF
CREATE DATABASE IF NOT EXISTS ${DB_NAME};
CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_USER_PWD}';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'%';
FLUSH PRIVILEGES;
EOF

echo "Stop MariaDB"
mysqladmin -uroot -p"${DB_ROOT_PWD}" shutdown

echo "Relaunching MariaDB in foreground"
exec mysqld