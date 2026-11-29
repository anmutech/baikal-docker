# Multi-stage build, see https://docs.docker.com/develop/develop-images/multistage-build/
#
# Versions: this Dockerfile has NO defaults for BAIKAL_VERSION / PHP_VERSION.
# The caller must always pass them, e.g.:
#   docker build \
#     --build-arg BAIKAL_VERSION=<value> \
#     --build-arg PHP_VERSION=<value> \
#     -f apache.dockerfile -t baikal:apache .
# versions.env at the repo root is the single edit point for the values this
# project ships.

# Global build arg, usable by the FROM line for the final image
ARG PHP_VERSION

FROM alpine AS builder
ARG BAIKAL_VERSION

ADD https://github.com/sabre-io/Baikal/releases/download/$BAIKAL_VERSION/baikal-$BAIKAL_VERSION.zip .
RUN apk add unzip && unzip -q baikal-$BAIKAL_VERSION.zip

# Final Docker image
FROM php:${PHP_VERSION}-apache

# Install Baikal and required dependencies
COPY --from=builder --chown=www-data:www-data baikal /var/www/baikal
# Any-UID support: CalDAV directory must be world-writable for Home Assistant fix.
RUN chmod 777 /var/www/baikal/vendor/sabre/dav/lib/CalDAV
RUN apt-get update            &&\
  apt-get install -y          \
    libcurl4-openssl-dev      \
    msmtp msmtp-mta           \
    libpq-dev                 &&\
  rm -rf /var/lib/apt/lists/* &&\
  docker-php-ext-install curl pdo pdo_mysql pdo_pgsql pgsql

# Configure Apache + HTTPS
COPY files/apache-unprivileged.conf /etc/apache2/sites-enabled/000-default.conf
# Enable support for BAIKAL_SERVERNAME and BAIKAL_SERVERALIAS
RUN chmod 777 /etc/apache2/sites-available/000-default.conf
# Update ports.conf to use unprivileged ports
RUN sed -i -E 's/^( *)Listen 80$/\1Listen 8080/' /etc/apache2/ports.conf && sed -i -E 's/^([[:space:]]*)Listen 443\b/\1Listen 8443/' /etc/apache2/ports.conf
RUN a2enmod rewrite ssl &&\
  openssl req -x509 -newkey rsa:2048 -subj "/C=  " -keyout /etc/ssl/private/baikal.private.pem -out /etc/ssl/private/baikal.public.pem -days 3650 -nodes &&\
  # Ensure any uid can read ssl certs
  chmod -R 777 /etc/ssl/private
RUN sed 's/expose_php = On/expose_php = Off/g' /usr/local/etc/php/php.ini-production > /usr/local/etc/php/php.ini
# Fixed-path mail: Use the absolute msmtp path and a fixed 0600 config written at
# boot by 50-start-msmtp.sh (which holds the contents of $MSMTPRC).
RUN echo "sendmail_path = '/usr/bin/msmtp --file=/tmp/msmtprc -t -i'" >> /usr/local/etc/php/php.ini

# Expose HTTPS & data directory
EXPOSE 8443
VOLUME /var/www/baikal/config
VOLUME /var/www/baikal/Specific

COPY files/docker-entrypoint.sh /docker-entrypoint.sh
COPY files/docker-entrypoint.d/*.sh files/docker-entrypoint.d/*.php files/docker-entrypoint.d/httpd-unprivileged/ /docker-entrypoint.d/
ENTRYPOINT [ "/docker-entrypoint.sh" ]
CMD  [ "apache2-foreground" ]
ENV UNPRIVILEGED=true
USER www-data