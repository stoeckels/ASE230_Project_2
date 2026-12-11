# MySQL image
# Ref: 4-1. Containerizing Laravel with Docker.pdf pp. 37-40; module3/code/1_Docker/4. Containerizing Laravel with Docker/docker/mysql/Dockerfile
FROM mysql:8.0

# Allow remote connections (for Docker networking)
ENV MYSQL_ROOT_HOST=%

# Minimal configuration for MySQL 8.0 compatibility
RUN echo '[mysqld]' > /etc/mysql/conf.d/laravel.cnf \
    && echo 'default-authentication-plugin=mysql_native_password' >> /etc/mysql/conf.d/laravel.cnf

EXPOSE 3306
