# Inception

*This project has been created as part
of the 42 curriculum by Audrey Malecki `<audmalec>`.*

## Description
This project aims to set up a small infrastructure composed of different services under specific rules. It is completly operating on a virtual machine, where docker compose must be installed. Each service runs in its dedicated container and communicates through Docker networking.

### Project Description
Using Docker ensures portability, scalability and consistency accross divers environments. It allows to containerize applications along with their dependencies. Deployment is then easier and more reliable.

Docker is used in this project for its main advantages:
- Isolating services in lightweight containers.
- Creating dedicated environment in each container for each service to run.
- Easing deployment using Docker Compose.

This project includes:
- A Makefile to create commands, build and clean the project.
- A Docker Compose file to set up the entire infrastructure.
- A .env file containing passwords, usernames and additional variables, needs to be added to create the infrastructure.
- A directory per service containing Dockerfile for the specific service and the configuration files & scripts.

### Comparisons
#### Virtual Machines vs Docker

| Virtual Machines | Docker |
|-----------------|--------|
| Run full OS instances | Share host OS kernel |
| Heavier, slower to start | Lightweight, fast startup |
| Higher resource usage | Efficient resource usage |
| Strong isolation | Process-level isolation |

👉 Docker was chosen for its lightweight nature and faster deployment capabilities.


#### Secrets vs Environment Variables

| Secrets | Environment Variables |
|--------|----------------------|
| Stored securely (encrypted) | Stored in plain text |
| Managed by orchestration tools | Easy to define and use |
| Better for sensitive data (passwords, keys) | Suitable for non-sensitive config |
| Limited exposure | Can be exposed in logs or system |

👉 Although secrets are preferred for sensitive information, environment variables were used because of limited numbers of passwords and usernames needed in this project.

#### Docker Network vs Host Network

| Docker Network | Host Network |
|---------------|-------------|
| Isolated network per container | Shares host network stack |
| Better security and separation | Less isolation |
| Slight performance overhead | Near-native performance |

👉 Docker networks are used to ensure proper isolation and secure communication between services.

#### Docker Volumes vs Bind Mounts

| Docker Volumes | Bind Mounts |
|----------------|-------------|
| Managed by Docker | Linked to host filesystem |
| Portable across environments | Host-dependent paths |
| Better for production | Useful for development |
| More secure and abstracted | Direct file access |

👉 Docker volumes are used for safety reasons as they are accessible only from Docker and not from the local environment.

## Instructions
A Makefile is available with the following commands :
```
make			# Build the entire infrastructure with the services
make up			# Start containers
make down		# Stop containers
make clean		# Clean docker compose entirely (images and volumes included)
make fclean		# Clean docker compose and directories on the virtual machine
make re			# Fclean and rebuild everything
```


## Resources
The following resources have been used to build this project:
- [Install Docker Engine on Debian](https://docs.docker.com/engine/install/debian/#install-using-the-repository)
- [Docker](https://docs.docker.com/reference/cli/docker/)
- [Docker Compose Quickstart](https://docs.docker.com/compose/gettingstarted)
- [You need to learn Docker RIGHT NOW!! // Docker Containers 101](https://www.youtube.com/watch?v=eGz9DS-aIeY)
- [Docker Compose will BLOW your MIND!! (a tutorial)](https://www.youtube.com/watch?v=DM65_JyGxCo&list=PL39rnP2UhFGx5M8xxgu2VvqlQHeNNeuvi&index=2)
- [You need to learn Virtual Machines RIGHT NOW!! (Kali Linux VM, Ubuntu, Windows)](https://www.youtube.com/watch?v=wX75Z-4MEoM&list=PL39rnP2UhFGx5M8xxgu2VvqlQHeNNeuvi)
- [Comprendre les volumes dans Docker](https://www.nicelydev.com/docker/principe-defintion-volumes-docker)


AI has been used within this project to:
- have a better understanding of configuration files.
- get information about bash commands to configure services with CLI.
- explore deeper some of the concepts of this project.
