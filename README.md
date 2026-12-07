# Baïkal

[![Latest images](https://github.com/anmutech/baikal-docker/actions/workflows/build-latest.yaml/badge.svg)](https://github.com/anmutech/baikal-docker/actions/workflows/build-latest.yaml) [![Experimental images](https://github.com/anmutech/baikal-docker/actions/workflows/build-experimental.yaml/badge.svg)](https://github.com/anmutech/baikal-docker/actions/workflows/build-experimental.yaml) ![Docker Pulls](https://img.shields.io/docker/pulls/anmutech/baikal) ![Docker Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm32v7%20%7C%20arm64v8%20%7C%20i386-informational)

This dockerfile provides a ready-to-go [Baïkal server](http://sabre.io/baikal/).

For more details, see [anmutech/baikal-docker (GitHub)](https://github.com/anmutech/baikal-docker).

**AI Disclosure:**
While I could maintain this repo by hand, I choose to use AI in the form of self-hosted open weight models.
If you don't like AI, consider using [aalmenar/baikal-docker](https://github.com/aalmenar/baikal-docker).

Every single change is manually reviewed and thoroughly tested by me, the AI is not able to commit to this repo.
Small changes are mostly done by hand, while bigger changes are usually assisted by agentic AI.
Unless missed, every commit assisted by AI has a trailer in the commit message of "Assisted-by: [model name]".

At the time of writing, I am using qwen3.8.

## Supported tags and respective Dockerfile links

Tags without a version are [weekly re-builds](https://github.com/anmutech/baikal-docker/actions/workflows/build-latest.yaml) to include the latest base image with the most recent updates:

- The latest Baïkal with the newest supported PHP:
  - `latest` / `apache` / `apache-unprivileged`
  - `nginx` / `nginx-unprivileged`
- The latest Baïkal with `OLDEST_PHP_VERSION` from [versions.env](versions.env)
  - `apache-php8.3` / `apache-unprivileged-php8.3`
  - `nginx-php8.3` / `nginx-unprivileged-php8.3`

Each Dockerfile builds two images.
One with `LATEST_PHP_VERSION` (the un-suffixed tag), and one with `OLDEST_PHP_VERSION` (the `-phpX` tag).
Both the Baïkal version and the two PHP versions are defined in a single place, [versions.env](versions.env).

I follow the same version naming scheme as [Baïkal](http://sabre.io/baikal/) themselves.

All tags support multiple architectures, e.g. `amd64`, `arm32v7`, and `arm64v8`.
Since 0.13.0 only `apache` based images support `i386`.

The latest additions are the **unprivileged** images: `nginx-unprivileged` and `apache-unprivileged`. Their default user is `nginx` or `www-data` respectively, **no `root` owned processes** run in the container, and the UID can be customized with `--user <uid>:<gid>` for the docker CLI, or `user: <uid>:<gid>` in a compose file.
More info here: [Unprivileged Image Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/unprivileged-guide.md)

For Baïkal version `0.13.1` (current), where `LATEST_PHP_VERSION = 8.5` & `OLDEST_PHP_VERSION = 8.3`:

- [`0.13.1`, `0.13.1-apache`, `0.13.1-apache-php8.3`, `0.13.1-php8.3`](https://github.com/anmutech/baikal-docker/blob/main/apache.dockerfile)
- [`0.13.1-nginx`, `0.13.1-nginx-php8.3`](https://github.com/anmutech/baikal-docker/blob/main/nginx.dockerfile)
- [`0.13.1-nginx-unprivileged`, `0.13.1-nginx-unprivileged-php8.3`](https://github.com/anmutech/baikal-docker/blob/main/nginx-unprivileged.dockerfile)
- [`0.13.1-apache-unprivileged`, `0.13.1-apache-unprivileged-php8.3`](https://github.com/anmutech/baikal-docker/blob/main/apache-unprivileged.dockerfile)

Previous versions:

- [`0.13.0`, `0.13.0-apache`, `0.13.0-apache-php8.3`, `0.13.0-php8.3`](https://github.com/anmutech/baikal-docker/blob/main/apache.dockerfile)
- [`0.13.0-nginx`, `0.13.0-nginx-php8.3`](https://github.com/anmutech/baikal-docker/blob/main/nginx.dockerfile)
- [`0.13.0-nginx-unprivileged`, `0.13.0-nginx-unprivileged-php8.3`](https://github.com/anmutech/baikal-docker/blob/main/nginx-unprivileged.dockerfile)
- [`0.13.0-apache-unprivileged`, `0.13.0-apache-unprivileged-php8.3`](https://github.com/anmutech/baikal-docker/blob/main/apache-unprivileged.dockerfile)

Previous versions by ckulka:

- [`0.10.1`, `0.10.1-apache`](https://github.com/ckulka/baikal-docker/blob/0.10.1+hafix/apache.dockerfile)
- [`0.10.1-apache-php8.2`, `0.10.1-php8.2`](https://github.com/ckulka/baikal-docker/blob/0.10.1+hafix/apache-php8.2.dockerfile)
- [`0.10.1-nginx`](https://github.com/ckulka/baikal-docker/blob/0.10.1+hafix/nginx.dockerfile)
- [`0.10.1-nginx-php8.2`](https://github.com/ckulka/baikal-docker/blob/0.10.1+hafix/nginx-php8.2.dockerfile)
- [`0.10.0`, `0.10.0-apache`](https://github.com/ckulka/baikal-docker/blob/0.10.0/apache.dockerfile)
- [`0.10.0-apache-php8.2`, `0.10.0-php8.2`](https://github.com/ckulka/baikal-docker/blob/0.10.0/apache-php8.2.dockerfile)
- [`0.10.0-nginx`](https://github.com/ckulka/baikal-docker/blob/0.10.0/nginx.dockerfile)
- [`0.10.0-nginx-php8.2`](https://github.com/ckulka/baikal-docker/blob/0.10.0/nginx-php8.2.dockerfile)
- [`0.9.5`, `0.9.5-apache`](https://github.com/ckulka/baikal-docker/blob/0.9.5/apache.dockerfile)
- [`0.9.5-apache-php8.2`, `0.9.5-php8.2`](https://github.com/ckulka/baikal-docker/blob/0.9.5/apache-php8.2.dockerfile)
- [`0.9.5-nginx`](https://github.com/ckulka/baikal-docker/blob/0.9.5/nginx.dockerfile)
- [`0.9.5-nginx-php8.2`](https://github.com/ckulka/baikal-docker/blob/0.9.5/nginx-php8.2.dockerfile)

For earlier versions all the way back to version 0.2.7, please search in the [ckulka tags](https://hub.docker.com/r/ckulka/baikal/tags) tab. Version 0.4.5 and older are only available for `amd64`. Version 0.9.0 and older do not support `i386`.

## Support me

I am maintaining this repo in my free time.
Please consider supporting me, if you like this project and would like to keep it alive.
[PayPal Donation](https://www.paypal.com/donate/?hosted_button_id=K9VY9GD799JEC)

## Quick reference

- **Where to file issues**:
  [https://github.com/anmutech/baikal-docker/issues](https://github.com/anmutech/baikal-docker/issues)
- **Supported architectures** ([more info](https://github.com/docker-library/official-images#architectures-other-than-amd64)):
  `amd64`, `arm32v7`, `arm64v8`, `i386 (apache only)`
- **Image updates**:
  [PRs for anmutech/baikal-docker](https://github.com/anmutech/baikal-docker/pulls)
- **Source of this description**:
  [https://github.com/anmutech/baikal-docker](https://github.com/anmutech/baikal-docker)

## What is Baïkal?

From [sabre.io/baikal](http://sabre.io/baikal/):

> Baïkal is a lightweight CalDAV+CardDAV server.
> It offers an extensive web interface with easy management of users, address books and calendars.
> It is fast and simple to install and only needs a basic php capable server.
> The data can be stored in a MySQL, a PostgreSQL or an SQLite database.
> Baïkal allows to seamlessly access your contacts and calendars from every device.
> It is compatible with iOS, Mac OS X, DAVx5 on Android, Mozilla Thunderbird and every other CalDAV and CardDAV capable application.
> Protect your privacy by hosting calendars and contacts yourself - with Baïkal.
> Baïkal is free and [open-source](https://github.com/sabre-io/Baikal), developed by [Net Gusto](http://netgusto.com) and [fruux](fruux.com) together with many [contributors](https://github.com/sabre-io/Baikal/graphs/contributors).
> It is released under the GNU GPL v3 license.
> Baïkal is powered by sabre/dav, while offering an administrative interface for easy management.

## How to use this image

The following command will start Baïkal:

```bash
docker run --rm -it -p 80:80 -v config:/var/www/baikal/config -v data:/var/www/baikal/Specific anmutech/baikal:nginx
```

Alternatively, use the provided [examples/docker-compose.yaml](https://github.com/anmutech/baikal-docker/blob/main/examples/docker-compose.yaml) from the Git repository:

```bash
docker compose up
```

You can now open [http://localhost](http://localhost) or [http://host-ip](http://host-ip) in your browser and use Baïkal.

### Advanced Configurations

See the other docker-compose files in [examples](https://github.com/anmutech/baikal-docker/blob/main/examples) and guides in [docs](https://github.com/anmutech/baikal-docker/blob/main/docs).

### Persistent Data

The image exposes the `/var/www/baikal/Specific` and `/var/www/baikal/config` folders, which contain the persistent data. These folders should be part of a regular backup.

If you want to use local folders instead of Docker volumes, see [examples/docker-compose.localvolumes.yaml](https://github.com/anmutech/baikal-docker/blob/main/examples/docker-compose.localvolumes.yaml) to avoid file permission issues.

Only the privileged `nginx` and `apache` images include the startup script `/docker-entrypoint.d/40-fix-baikal-file-permissions.sh` ([Apache httpd](https://github.com/anmutech/baikal-docker/blob/main/files/docker-entrypoint.d/httpd/40-fix-baikal-file-permissions.sh), [nginx](https://github.com/anmutech/baikal-docker/blob/main/files/docker-entrypoint.d/nginx/40-fix-baikal-file-permissions.sh)).
To enable this script set the environment variable `BAIKAL_ENABLE_CHOWN` to `true`. It then ensures that the file permissions are correct for all volumes mounted inside the Baïkal install directory `/var/www/baikal/`.
The unprivileged images (`nginx-unprivileged`, `apache-unprivileged`) cannot fix permissions, they print how to fix the issue on the host and abort startup.

### Healthchecks

The `baikal` service in every [compose example](https://github.com/anmutech/baikal-docker/blob/main/examples) carries a `healthcheck` that uses the container's built-in `php` to fetch its own homepage and assert it contains the string `Baïkal is running alright.`. Projects that include a database container (`mysql`, `mariadb`, `postgres`) also give the `db` service a healthcheck (`mysqladmin ping` / `pg_isready`) and start `baikal` only once that dependency is `service_healthy`.

The `healthcheck` fails on fresh installs until Baïkal has been initialized.

### Further Guides

You can find more installation and configuration guides here:

- [Auto Backup and Upgrade Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/auto-backup-and-upgrade-guide.md)
- [Database Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/database-guide.md)
- [Email Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/email-guide.md)
- [Home Assistant Fix](https://github.com/anmutech/baikal-docker/blob/main/docs/home-assistant-fix.md)
- [SSL Certificate Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/ssl-certificates-guide.md)
- [systemd Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/systemd-guide.md)
- [Unprivileged Image Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/unprivileged-guide.md)
- [Unraid Installation Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/unraid-installation-guide.md)

## Image Variants

The `anmutech/baikal` images come in several flavors, each designed for a specific use case.

### `anmutech/baikal:<version>`

This is the defacto image and follows the official guidelines the closest using Apache httpd.

With that being said, it's worth checking out the `nginx` variant as it requires fewer resources and produces no warning messages out-of-the-box.

If you are unsure about what your needs are, you probably want to use this one though.

### `anmutech/baikal:apache`

This image relies on Apache httpd and uses the [official PHP image](https://hub.docker.com/_/php/) that's packaged with the Apache web server.

It also ships with HTTPS support and self-signed certificates, which can be replaced by user-provided certificates - for more details, see the [SSL Certificate Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/ssl-certificates-guide.md).

This image uses environment variables to set Apache's `ServerName` and `ServerAlias` directives to avoid Apache httpd's warnings in the logs.

The `BAIKAL_SERVERNAME` environment variable is used to set the global `ServerName` directive, e.g. `dav.example.io`. For more details, see [Apache Core Features: ServerName Directive](https://httpd.apache.org/docs/2.4/mod/core.html#servername).

The `BAIKAL_SERVERALIAS` environment variable is used to set the `ServerAlias` directive of the `VirtualHost`s, e.g. `dav.example.org dav.example.com`. For more details, see [Apache Core Features: ServerAlias Directive](https://httpd.apache.org/docs/2.4/mod/core.html#serveralias).

### `anmutech/baikal:nginx`

This image relies on [nginx](https://www.nginx.com/) and uses the [official nginx image](https://hub.docker.com/_/nginx/).

Compared to the Apache variant, it is significantly smaller (less than half the size) and produces no warning messages out-of-the-box.

### `anmutech/baikal:nginx-unprivileged`

This image relies on [nginx](https://www.nginx.com/) and uses the [official nginx-unprivileged image](https://hub.docker.com/r/nginx/nginx-unprivileged/).

Compared to the privileged NGINX variant, it has no `root` owned processes running inside the container, and it supports a custom user and group id.
For more info: [Unprivileged Image Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/unprivileged-guide.md)

### `anmutech/baikal:apache-unprivileged`

This is the unprivileged variant of the `apache` image. It relies on the [official PHP Apache image](https://hub.docker.com/_/php/) and, like the privileged `apache` image, ships with HTTPS support and self-signed certificates (on container port `8443`), which can be replaced by user-provided certificates - see the [SSL Certificate Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/ssl-certificates-guide.md).

Compared to the privileged `apache` image, it has no `root` owned processes running inside the container, and it supports a custom user and group id.
It also supports the `BAIKAL_SERVERNAME` and `BAIKAL_SERVERALIAS` environment variables, just like the privileged `apache` image (see the [`apache` variant](#anmutechbaikalapache) above).
For more info: [Unprivileged Image Guide](https://github.com/anmutech/baikal-docker/blob/main/docs/unprivileged-guide.md)

### `anmutech/baikal:experimental`

This image has the latest code from the source repository [anmutech/baikal-docker](https://github.com/anmutech/baikal-docker), mainly used for testing before a version is released. Use this at your own risk.

## Building

The Dockerfiles have **no default** values for the `BAIKAL_VERSION` and `PHP_VERSION` build args — every build must supply them explicitly, so the build can never silently use a stale version. The [versions.env](versions.env) file at the repository root is the single place to read those values from.

To build the Apache image (using the latest supported PHP) from a local clone of this repository:

```sh
. ./versions.env   # exports BAIKAL_VERSION, LATEST_PHP_VERSION, OLDEST_PHP_VERSION
docker build \
  --build-arg BAIKAL_VERSION="$BAIKAL_VERSION" \
  --build-arg PHP_VERSION="$LATEST_PHP_VERSION" \
  -f apache.dockerfile -t baikal:local .
```

The same command works for the nginx image; just point at the other file:

```sh
docker build \
  --build-arg BAIKAL_VERSION="$BAIKAL_VERSION" \
  --build-arg PHP_VERSION="$OLDEST_PHP_VERSION" \
  -f nginx.dockerfile -t baikal:nginx-oldest .
```

Or the nginx-unprivileged image:

```sh
docker build \
  --build-arg BAIKAL_VERSION="$BAIKAL_VERSION" \
  --build-arg PHP_VERSION="$OLDEST_PHP_VERSION" \
  -f nginx-unprivileged.dockerfile -t baikal:nginx-unprivileged-oldest .
```

Or the apache-unprivileged image:

```sh
docker build \
  --build-arg BAIKAL_VERSION="$BAIKAL_VERSION" \
  --build-arg PHP_VERSION="$LATEST_PHP_VERSION" \
  -f apache-unprivileged.dockerfile -t baikal:apache-unprivileged .
```

Omitting either `--build-arg`, or supplying a `PHP_VERSION` that has no matching PHP packages available, will fail the build — that is intentional.
