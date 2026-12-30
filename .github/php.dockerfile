ARG PHP_DOCKER_VERSION
FROM php:${PHP_DOCKER_VERSION}-cli

# Debian bullseye is EOL and its packages have moved to archive.debian.org
RUN sed -i \
        -e 's|http://deb.debian.org/debian-security|https://archive.debian.org/debian-security|g' \
        -e 's|http://deb.debian.org/debian|https://archive.debian.org/debian|g' \
        /etc/apt/sources.list \
    && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid-until

RUN apt update

RUN apt -yqq install unzip libsqlite3-dev libonig-dev ca-certificates

RUN curl -o /usr/bin/composer https://getcomposer.org/composer.phar && chmod +x /usr/bin/composer

RUN docker-php-ext-install bcmath mbstring pdo_sqlite > /dev/null

COPY workflows/bin/install-ffi.sh install-ffi.sh

RUN chmod +x install-ffi.sh && ./install-ffi.sh
