#!/bin/sh

# Override Apache ServerName / ServerAlias (if specified) in the httpd config.
#
# The per-vhost "ServerName" (present in the shipped conf, default
# dav.example.com) is required: without it Apache appends the listen port to
# absolute redirects, breaking clients dialing the mapped port. We only
# *override* it here when BAIKAL_SERVERNAME is set.
#
# We rewrite via a temp file + cp (not `sed -i`): the config lives in a
# root-owned directory this image cannot write to as the unprivileged user,
# but the file itself is world-writable, so cp over it succeeds.

APACHE_CONFIG="/etc/apache2/sites-available/000-default.conf"

# Helper: apply a sed expression to the config, www-data-safe.
apply() {
  TMP="$(mktemp)"
  sed "$1" "$APACHE_CONFIG" > "$TMP" && cp "$TMP" "$APACHE_CONFIG"
  rm -f "$TMP"
}

if [ -n "${BAIKAL_SERVERNAME:-}" ]
then
  # Replace the active per-vhost ServerName line(s) with the requested value.
  apply "s/ServerName .*/ServerName $BAIKAL_SERVERNAME/g"
fi

if [ -n "${BAIKAL_SERVERALIAS:-}" ]
then
  # Turn the ServerAlias placeholder comment into a real directive.
  apply "s/# InjectedServerAlias .*/ServerAlias $BAIKAL_SERVERALIAS/g"
fi
