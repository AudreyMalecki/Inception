# User Documentation

This project sets up a complete web infrastructure using Docker containers. The stack typically includes:

- Nginx: A web server that handles HTTPS connections.
- WordPress: A content management system to host a website.
- MariaDB: A database used by WordPress to store data.

Each service runs in its own container and they communicate through a Docker network.

## Starting the project
To build and start all the services, run at the root of the repository:
```
make
```
It builds the Docker images, creates the network, sets up the volumes and starts all the containers.

## Stopping the project

To only stop the services, run:
```
make down
```

To clean the Docker compose, run
```
make clean
```

To clean the entire project, use:
```
make fclean
```

## Accessing the website

Once everything is set up, check all the containers are up and running, using:
```
docker ps
```

Then, to check the website, open a browser and go to:
```
https://audmalec.42.fr
```
You should see the default WordPress site.

## Accessing the admin panel

To access the admin panel, in the browser go to:
```
https://audmalec.42.fr/wp-admin
```
Login using, either the editor credentials, or the admin credantials based on your needs.

## Credentials management

Credentials are stored in a .env file in ```/srcs/``` directory.

It must include:
- DB_NAME
- DB_USER
- DB_USER_PWD
- DB_ROOT_PWD
- WP_DB_HOST
- WP_DB_USER
- WP_DB_PWD
- WP_DB_NAME
- DOMAIN_NAME
- WP_ADMIN_USER
- WP_ADMIN_PWD
- WP_ADMIN_EMAIL
- WP_USER_NAME
- WP_USER_EMAIL
- WP_USER_PWD

## Checking service status

To verify all the containers are up and running:
```
docker ps
```
You should see containers for :
- Nginx
- Wordpress
- MariaDB

To check logs:
```
docker logs <container_name>
```