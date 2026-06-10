# Developer Documentation

This document explains how to set up, build, and manage the infrastructure from a developer perspective. The project uses Docker and Docker Compose to orchestrate multiple services (Nginx, WordPress, MariaDB).

## Prerequisites

The following must be installed before project launch:
- Docker (20.10+)
- Make

Check installations with:
```
docker --version
make --version
```

## Project setup

### 1. Clone the repository
```
git clone <repository-url>
cd <project_folder>
```

### 2. Environment configuration

Create a .env file in ```/srcs/``` folder:
```
touch .env
```

It must include the following variables:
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

## Build and launch

### Using Makefile

```
make			# Build the entire infrastructure with the services
make up			# Start containers
make down		# Stop containers
make clean		# Clean docker compose entirely (images and volumes included)
make fclean		# Clean docker compose and directories on the virtual machine
make re			# Fclean and rebuild everything
```

### Using docker compose

```
docker compose -f ./srcs/docker-compose.yml up -d 					# Start containers
docker compose -f ./srcs/docker-compose.yml down					# Stop containers
docker compose -f ./srcs/docker-compose.yml down --rmi all -v		# Stop containers clean volumes & images
```

## Managing containers

### List running containers
```
docker ps
```

### List all containers
```
docker ps -a
```

### Enter a container and execute commands in it
```
docker exec -it <container_name> bash
```

### Check logs of a container
```
docker logs <container_name>
```

## Managing volumes

### List volumes
```
docker volume ls
```

### Inspect a volume
```
docker volume inspect <volume_name>
```

### Remove volumes
```
docker volume rm <volume_name>
```

## Managing networks

### List networks
```
docker network ls
```

### Inspect a network
```
docker network inspect <network_name>
```

## Data persistence

Docker volumes are used to persist data.
They store their data within the folder: ```/home/audmalec/data```.

For further information regarding volumes options, refer to the file ```docker-compose.yml```.

This ensures the data is not lost when containers stop and restart. Yet, when using ```make fclean``` command, they would be erased.

## Notes for Developers

- Ensure port 443 is available (HTTPS).
- Containers communicate via a Docker network defined in docker-compose.yml.
- Configuration files (Nginx, WordPress, MariaDB) are in ```srcs``` folder for each corresponding services :
	- ./requirements/nginx/
	- ./requirements/wordpress/
	- ./requirements/mariadb/