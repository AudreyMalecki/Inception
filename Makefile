all: build add-host
	docker compose -f ./srcs/docker-compose.yml up -d --build

add-host:
	@grep -qxF '127.0.0.1 audmalec.42.fr' /etc/hosts || \
	sudo sh -c 'echo "127.0.0.1 audmalec.42.fr" >> /etc/hosts'

build:
	mkdir -p /home/audmalec/data/mariadb
	mkdir -p /home/audmalec/data/wordpress
	chmod 777 /home/audmalec/data

up:
	docker compose -f ./srcs/docker-compose.yml up -d

down:
	docker compose -f ./srcs/docker-compose.yml down

clean:
	docker compose -f ./srcs/docker-compose.yml down --rmi all -v

fclean: clean
	sudo rm -rf /home/audmalec/data/
	sudo sed -i.bak '/127\.0\.0\.1 audmalec\.42\.fr/d' /etc/hosts

re: fclean all

.PHONY: all add-host build up down clean fclean re