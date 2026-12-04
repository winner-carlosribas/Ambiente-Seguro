FROM php:8.2.35-cli

RUN apt-get update \
 && apt-get install -y --no-install-recommends git unzip \
 && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# PHP em ISO-8859-1
RUN echo 'default_charset = "ISO-8859-1"' > /usr/local/etc/php/conf.d/charset.ini

# usuario sem privilegios de root
RUN useradd -m -s /bin/bash dev && mkdir /app && chown dev:dev /app
USER dev
WORKDIR /app

CMD ["sleep", "infinity"]
