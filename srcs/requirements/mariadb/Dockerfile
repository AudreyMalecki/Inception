FROM debian:bookworm

RUN apt update -y
RUN apt upgrade -y
RUN apt install mariadb-server mariadb-client -y

# Create socket and give permissions in the folder for mysql to work
RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld

# Copy config file and starter script
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
COPY tools/init_db.sh /

RUN	chmod +x /init_db.sh

EXPOSE 3306

ENTRYPOINT ["/init_db.sh"]