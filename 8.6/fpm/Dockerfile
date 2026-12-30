FROM php:8.6-fpm-bookworm

ENV ACCEPT_EULA=Y

# Install prerequisites required for tools and extensions installed later on.
RUN apt-get update \
    && apt-get install -y apt-transport-https curl gnupg2 libicu-dev libpng-dev libzip-dev nano unzip \
    && rm -rf /var/lib/apt/lists/*

# Install prerequisites for the sqlsrv and pdo_sqlsrv PHP extensions.
RUN curl -sSL -O https://packages.microsoft.com/config/debian/$(grep VERSION_ID /etc/os-release | cut -d '"' -f 2 | cut -d '.' -f 1)/packages-microsoft-prod.deb \
    && dpkg -i packages-microsoft-prod.deb \
    && rm packages-microsoft-prod.deb \
    && apt-get update \
    && apt-get install -y msodbcsql18 mssql-tools18 unixodbc-dev \
    && rm -rf /var/lib/apt/lists/*

# Install built-in PHP extensions. PHP 8.6 images no longer ship pecl, so
# remote extensions are installed via PIE below. Zend OPcache is already
# enabled in the base image, and ds/pcov are not available for PHP 8.6.
RUN docker-php-ext-install bcmath exif gd intl pcntl zip

# Install remote extensions via PIE.
COPY --from=ghcr.io/php/pie:bin /pie /usr/bin/pie
RUN apt-get update \
    && apt-get install -y --no-install-recommends $PHPIZE_DEPS libtool unixodbc-dev unzip \
    && pie install phpredis/phpredis \
    && pie install microsoft/sqlsrv \
    && pie install microsoft/pdo_sqlsrv \
    && apt-get purge -y --auto-remove $PHPIZE_DEPS libtool \
    && rm -rf /var/lib/apt/lists/*

# Setting the work directory.
WORKDIR /var/www
