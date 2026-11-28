#!/bin/sh
# Proxies to tailshare-manager on the host (10.21.0.1 is the gateway of
# umbrel_main_network) and adds its basic-auth header, so the umbrelOS
# login is the only login.
set -eu
if [ ! -s /run/tailshare-password ]; then
  echo "tailshare-manager password file missing; is the host service installed?" >&2
  exit 1
fi
auth=$(printf 'admin:%s' "$(tr -d '\r\n' < /run/tailshare-password)" | base64 | tr -d '\n')
cat > /etc/nginx/conf.d/default.conf <<CONF
server {
  listen 8080;
  client_max_body_size 1m;
  location / {
    proxy_pass http://10.21.0.1:8470;
    proxy_set_header Authorization "Basic ${auth}";
    proxy_hide_header WWW-Authenticate;
    proxy_http_version 1.1;
    proxy_read_timeout 60s;
  }
}
CONF
exec nginx -g 'daemon off;'
