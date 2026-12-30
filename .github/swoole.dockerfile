ARG SWOOLE_DOCKER_VERSION
FROM phpswoole/swoole:${SWOOLE_DOCKER_VERSION}

# Debian bullseye is EOL and its packages have moved to archive.debian.org
RUN sed -i \
        -e 's|http://deb.debian.org/debian-security|https://archive.debian.org/debian-security|g' \
        -e 's|http://security.debian.org/debian-security|https://archive.debian.org/debian-security|g' \
        -e 's|http://deb.debian.org/debian|https://archive.debian.org/debian|g' \
        /etc/apt/sources.list \
    && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid-until

RUN apt update

RUN apt -yqq install unzip libsqlite3-dev libonig-dev

RUN docker-php-ext-install bcmath mbstring pdo_sqlite > /dev/null

COPY workflows/bin/install-ffi.sh install-ffi.sh

RUN chmod +x install-ffi.sh && ./install-ffi.sh
