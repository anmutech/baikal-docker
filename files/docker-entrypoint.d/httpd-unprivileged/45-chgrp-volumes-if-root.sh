#!/bin/sh
# When the container runs as root (e.g. rootless Docker via --user 0:0), the
# Apache workers drop privileges to www-data and cannot write root-owned
# files in the data volumes. Fix that by making the volumes' group
# www-data and granting group write access, while keeping the uid-0 owner
# (the host user behind rootless '0'). Non-root runs cannot chgrp files
# they don't own, so this is a no-op.

ME=$(basename "$0")
BAIKAL_ROOT="${BAIKAL_ROOT:-/var/www/baikal}"

if [ "$(id -u 2>/dev/null || echo '?')" != "0" ]
then
  # Not root: nothing to do.
  exit 0
fi

FAILED=""
for dir in config Specific
do
  D="$BAIKAL_ROOT/$dir"
  if [ ! -d "$D" ]
  then
    echo "$ME: WARN: directory not found at $D; skipping"
    continue
  fi
  # chgrp + group-writable: the worker (www-data) gains access through the
  # group while the owner stays uid 0.
  if chgrp -R www-data "$D" 2>/dev/null && chmod -R g+rwX "$D" 2>/dev/null
  then
    echo "$ME: chgrp $D (recursive) to www-data, granted group write (root boot)"
  else
    echo "$ME: WARN: failed to chgrp $D to www-data"
    FAILED="yes"
  fi
done

[ -n "$FAILED" ] && exit 1
exit 0
