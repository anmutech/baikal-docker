#!/bin/sh

# Start PHP-FPM directly, not via the package's init script.
# The socket and pid are in /tmp, the error log is symlinked to
# /dev/stderr.
set -e
ME=$(basename "$0")

FPM_BIN=$(ls /usr/sbin/php-fpm* 2>/dev/null | head -n1)
if [ -z "$FPM_BIN" ]; then
  echo "$ME: ERROR: no php-fpm binary found in /usr/sbin" >&2
  exit 1
fi
FPM_CONF=$(ls -d /etc/php/*/fpm/php-fpm.conf 2>/dev/null | head -n1)
if [ -z "$FPM_CONF" ]; then
  echo "$ME: ERROR: no php-fpm.conf found under /etc/php" >&2
  exit 1
fi

if [ "$(id -u)" = "0" ]; then
  # root requires listen.owner/group to properly drop privileges for workers.
  # The pool file sits next to the main php-fpm.conf (same version dir).
  POOL_CONF="${FPM_CONF%/*}/pool.d/www.conf"
  if [ ! -f "$POOL_CONF" ]; then
    echo "$ME: ERROR: pool config not found at $POOL_CONF" >&2
    exit 1
  fi
  # drop any existing ones, then append exactly one of each
  # prevent multiple entries on container restart
  sed -i -E '/^(user|group|listen\.owner|listen\.group)[[:space:]]*=/d' "$POOL_CONF"
  {
    echo "user = nginx"
    echo "group = nginx"
    echo "listen.owner = nginx"
    echo "listen.group = nginx"
  } >> "$POOL_CONF"
fi

# $FPM_ARGS is intentionally unquoted (empty or exactly one token).
"$FPM_BIN" --daemonize --fpm-config "$FPM_CONF"
