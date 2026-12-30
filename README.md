# docker-php-mssql

Docker images based on the [official Docker PHP images](https://hub.docker.com/_/php/) with
the [Microsoft SQL Server Driver](https://github.com/Microsoft/msphpsql) already installed.

The images are checked every 3 hours against their corresponding upstream images and rebuilt when an upstream layer prefix changes. Pushes and manual `workflow_dispatch` runs rebuild all 22 images; pull requests rebuild only the 16 base images.

## Usage

You can pull one of the images with `docker pull namoshek/php-mssql:<tag>`.
To run a container with an image, you can also use `docker run namoshek/php-mssql:<tag>` directly.

## Available Versions

For the moment, the primary goal of this repository is to support the following configurations:

- PHP 8.6 (based on Alpine Linux) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

  - With nano, nodejs, npm, yarn and composer added to the CLI version
  - With bcmath, exif, gd, intl, pcntl, redis, and zip as additional PHP extensions (Zend OPcache is already enabled in the base image; ds and pcov are not available for PHP 8.6)
  - Tags: `namoshek/php-mssql:8.6-cli-alpine`, `namoshek/php-mssql:8.6-fpm-alpine`

- PHP 8.6 (based on Debian Bookworm) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

  - With nano, nodejs, npm, yarn and composer added to the CLI version
  - With bcmath, exif, gd, intl, pcntl, redis, and zip as additional PHP extensions (Zend OPcache is already enabled in the base image; ds and pcov are not available for PHP 8.6)
  - Tags: `namoshek/php-mssql:8.6-cli`, `namoshek/php-mssql:8.6-fpm`

- PHP 8.5 (based on Alpine Linux) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

  - With nano, nodejs, npm, yarn and composer added to the CLI version
  - With bcmath, ds, exif, gd, intl, opcache, pcntl, redis, and zip as additional PHP extensions
  - With pcov as additional PHP extension on the CLI image
  - Tags: `namoshek/php-mssql:8.5-cli-alpine`, `namoshek/php-mssql:8.5-fpm-alpine`
  - Tags: `namoshek/php-mssql:8.5-cli-alpine-swoole`, `namoshek/php-mssql:8.5-fpm-alpine-swoole` (with Swoole PHP extension)

- PHP 8.5 (based on Debian Bookworm) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

  - With nano, nodejs, npm, yarn and composer added to the CLI version
  - With bcmath, ds, exif, gd, intl, opcache, pcntl, redis, and zip as additional PHP extensions
  - With pcov as additional PHP extension on the CLI image
  - Tags: `namoshek/php-mssql:8.5-cli`, `namoshek/php-mssql:8.5-fpm`

- PHP 8.4 (based on Alpine Linux) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

  - With nano, nodejs, npm, yarn and composer added to the CLI version
  - With bcmath, ds, exif, gd, intl, opcache, pcntl, redis, and zip as additional PHP extensions
  - With pcov as additional PHP extension on the CLI image
  - Tags: `namoshek/php-mssql:8.4-cli-alpine`, `namoshek/php-mssql:8.4-fpm-alpine`
  - Tags: `namoshek/php-mssql:8.4-cli-alpine-swoole`, `namoshek/php-mssql:8.4-fpm-alpine-swoole` (with Swoole PHP extension)

- PHP 8.4 (based on Debian Bookworm) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

  - With nano, nodejs, npm, yarn and composer added to the CLI version
  - With bcmath, ds, exif, gd, intl, opcache, pcntl, redis, and zip as additional PHP extensions
  - With pcov as additional PHP extension on the CLI image
  - Tags: `namoshek/php-mssql:8.4-cli`, `namoshek/php-mssql:8.4-fpm`

- PHP 8.3 (based on Alpine Linux) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

  - With nano, nodejs, npm, yarn and composer added to the CLI version
  - With bcmath, ds, exif, gd, intl, opcache, pcntl, redis, and zip as additional PHP extensions
  - With pcov as additional PHP extension on the CLI image
  - Tags: `namoshek/php-mssql:8.3-cli-alpine`, `namoshek/php-mssql:8.3-fpm-alpine`
  - Tags: `namoshek/php-mssql:8.3-cli-alpine-swoole`, `namoshek/php-mssql:8.3-fpm-alpine-swoole` (with Swoole PHP extension)

- PHP 8.3 (based on Debian Bookworm) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

  - With nano, nodejs, npm, yarn and composer added to the CLI version
  - With bcmath, ds, exif, gd, intl, opcache, pcntl, redis, and zip as additional PHP extensions
  - With pcov as additional PHP extension on the CLI image
  - Tags: `namoshek/php-mssql:8.3-cli`, `namoshek/php-mssql:8.3-fpm`



The exact versions can vary from build to build.
To see a list of all available tags, please have a look at the [Docker Hub image page](https://hub.docker.com/r/namoshek/php-mssql).

### Discontinued Images

The following images are not built anymore, but old builds may still be available on Docker Hub (not recommended for production):

- PHP 7.3 (based on Debian Stretch) + Microsoft ODBC Driver 17 + sqlsrv + pdo_sqlsrv (FPM and CLI)
- PHP 7.4 (based on Debian Buster) + Microsoft ODBC Driver 17 + sqlsrv + pdo_sqlsrv (FPM and CLI)
- PHP 8.0 (based on Alpine Linux) + Microsoft ODBC Driver 17 + sqlsrv + pdo_sqlsrv (FPM and CLI)
- PHP 8.0 (based on Debian Buster) + Microsoft ODBC Driver 17 + sqlsrv + pdo_sqlsrv (FPM and CLI)
- PHP 8.1 (based on Alpine Linux) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)
- PHP 8.1 (based on Debian Bookworm) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)
- PHP 8.2 (based on Alpine Linux) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)
- PHP 8.2 (based on Debian Bookworm) + Microsoft ODBC Driver 18 + sqlsrv + pdo_sqlsrv (FPM and CLI)

## Configuration

To change the PHP configuration, have a look at [the official PHP Docker image repository](https://hub.docker.com/_/php/).

## Building the Images locally

After cloning the repository, the images can be built locally using the following command:

```sh
docker build -t namoshek/php-mssql:<tag> <version>/<type>
```

Building the PHP 8.5 CLI image looks like this:

```sh
docker build -t namoshek/php-mssql:8.5-cli 8.5/cli
```

## Contributing

If you want to contribute the sources for other PHP versions, I'll appreciate it. Please send a pull request.

## License

The code is licensed under the [MIT license](LICENSE).
