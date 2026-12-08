#!/bin/sh

export NGINX_CONF="/tmp/nginx.conf"

./refresh-bangs.sh &
./refresh-dicts.sh &

echo -en "waiting for all hosts to come up";
while ! nginx -c "$NGINX_CONF" -t /dev/null 2>/dev/null; do
    echo -en .
    sleep 0.1
done
echo " ready!"

exec nginx -c "$NGINX_CONF"

