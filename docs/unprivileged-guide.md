# Unprivileged Image Guide

This guide covers the `anmutech/baikal:nginx-unprivileged` and `anmutech/baikal:apache-unprivileged` images (and their `…-phpX` tags).
They run all their processes as the **non-root user** of their base image, instead of starting out as root.
The default user is `nginx` for the nginx variant, and `www-data` for the Apache variant.
Each is functionally the same as its privileged counterpart, reworked so it works in environments where running containers as root is not desired. They also support setting the user UID/GID.

- **No root processes inside the container** — a compromised container does not directly hand the attacker root.
- **Follows any uid/gid** — one `user:` line aligns the web workers, PHP, and the data volumes, which is ideal for matching an existing host user.

|                                            | `nginx-unprivileged`       | `apache-unprivileged`                                              |
| ------------------------------------------ | -------------------------- | ------------------------------------------------------------------ |
| Runtime user (default)                     | `nginx` (uid 101)          | `www-data` (uid 33)                                                |
| Container ports                            | `8080`                     | `8080` (HTTP), `8443` (HTTPS, self-signed certs by default)        |
| `BAIKAL_SERVERNAME` / `BAIKAL_SERVERALIAS` | not applicable (no Apache) | supported, same as the `apache` image (see [README](../README.md)) |

> [!NOTE]
> If there is no requirement to use root inside the container, these images are the better choice over the privileged variants. The privileged images (`apache`, `nginx`) run the container's entrypoint as root. The unprivileged images never need to.

See [examples/docker-compose.unprivileged.yaml](../examples/docker-compose.unprivileged.yaml) for a starter template.

## What changes compared to the privileged images

Everything used day-to-day (web interface, CalDAV/CardDAV, email, database) behaves the same. The differences are in **how the container runs**.

|                             | Privileged (`nginx`, `apache`)                        | Unprivileged                                                            |
| --------------------------- | ----------------------------------------------------- | ----------------------------------------------------------------------- |
| Runtime user                | root (drops to the worker user for the web processes) | non-root: `nginx` (uid 101) or `www-data` (uid 33)                      |
| Change runtime user         | **not possible**                                      | possible ([Run as specific user](#running-as-a-specific-user))          |
| Listens on                  | `80` (and `443` for the apache images)                | `8080` (and `8443` for `apache-unprivileged`)                           |
| Correcting volume ownership | possible (opt-in via `BAIKAL_ENABLE_CHOWN`)           | **not possible** (a non-root user cannot `chown` files it does not own) |

### Ports

The unprivileged images listen on **`8080`** inside the container. Map the preferred host port onto `8080`:

```yaml
# Shortened example docker-compose.yaml
services:
  baikal:
    image: anmutech/baikal:nginx-unprivileged
    ports:
      - "80:8080" # host:container — the host side can be anything
# For a production ready file see:
# https://github.com/anmutech/baikal-docker/examples/docker-compose.unprivileged.yaml
```

The `apache-unprivileged` image additionally serves **HTTPS on `8443`** with self-signed certificates out of the box, exactly like the privileged `apache` image; map it as `443:8443` and see the [SSL Certificate Guide](ssl-certificates-guide.md) to replace the certificates.

> [!NOTE]
> The compose healthcheck, if used, must connect to port `8080`.
> The healthcheck on the privileged images requires connecting to port `80`.

### Volume ownership

> [!IMPORTANT]
> This is only relevant for the persistent data case, where volumes are bind mounted to directories. Users of normal volumes like in the [examples/docker-compose.unprivileged.yaml](../examples/docker-compose.unprivileged.yaml) can skip this section.

Because the container runs non-root, it **cannot `chown`** bind mounted `config` and `Specific` volumes the way the privileged images do when `BAIKAL_ENABLE_CHOWN` is set.
The directory ownership on the host must match the user the container runs as, **before** it is started.

On startup, `40-verify-volume-writability.sh` probes both data volumes, and if they are not writable it **fails** with an error message what needs to be fixed, and how.

Two ways to make it work:

1. **Match ownership to the default user.** The default runtime user is `nginx` (uid `101`) for `nginx-unprivileged`, or `www-data` (uid `33`) for `apache-unprivileged`. On the host:

   ```sh
   chown -R 101:101 ./config ./data   # nginx-unprivileged
   chown -R 33:33 ./config ./data     # apache-unprivileged
   ```

2. **Run as the host user that already owns the dirs.** Pick any uid/gid and tell the runtime to use it:

   ```yaml
   # docker-compose.yaml
   services:
     baikal:
       image: anmutech/baikal:nginx-unprivileged
       user: "1000:1000" # run as this host user; make sure the volumes are already owned by 1000
   ```

   The container's PHP and the Baïkal data all follow whichever user is passed, so a single `user:` line keeps everything consistent.

> [!NOTE]
> When the container is started as root anyway (e.g. **rootless docker / podman** with `--user 0:0`), `45-chgrp-volumes-if-root.sh` makes up for this at boot: it `chgrp`s both data volumes to the runtime user and grants group write, so the web workers can write them while the owner stays uid 0.

### Email, Backups, Upgrades, Home Assistant fix, Databases

The following work **identically** to the privileged images, the same guides apply:

- **Auto Backup & Upgrade:** See the [Auto Backup and Upgrade Guide](auto-backup-and-upgrade-guide.md)
- **Email:** See the [Email Guide](email-guide.md)
- **Home Assistant fix:** See the [Home Assistant Fix Guide](home-assistant-fix.md)
- **Databases:** See the [Database Guide](database-guide.md)

## Running as a specific user

The images are built to follow **whatever** uid/gid they are launched with.

```sh
docker run --rm -it -p 80:8080 \
  --user 1000:1000 \
  anmutech/baikal:nginx-unprivileged
```

The same applies to `anmutech/baikal:apache-unprivileged`; it additionally needs `-p 443:8443` for HTTPS.

> [!DANGER]
> The images allow setting the user to `0:0`, resulting in the startup process running as `root` inside the container. The worker processes will drop down to `nginx` or `www-data` respectively.
> Other sensitive UID/GID combos depend on the system the container is deployed on.
> This option is included to let users of **rootless docker, or podman** have the `config` and `Specific` volumes map to their user.
> **Do not set the user to `0:0` unless running rootless! Do not expose to the internet!**

## Known Issues
