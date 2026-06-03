FROM php:8.2-apache

RUN docker-php-ext-install pdo pdo_mysql

COPY entries.php /var/www/html/entries.php

EXPOSE 80
