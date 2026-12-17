FROM php:8.4-cli-alpine

RUN apk add --no-cache git unzip libzip-dev postgresql-dev \
    && docker-php-ext-install pdo_pgsql zip \
    && php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');" \
    && php composer-setup.php --install-dir=/usr/local/bin --filename=composer \
    && rm composer-setup.php

WORKDIR /var/www
EXPOSE 8000

