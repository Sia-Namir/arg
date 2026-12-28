#!/bin/sh
set -eu

cp /etc/xray/config.json /tmp/config.json
cp /etc/nginx/nginx.conf /tmp/nginx.conf

sed -i "s#UUID#${UUID}#g; s#VMESS_WSPATH#${VMESS_WSPATH}#g; s#VLESS_WSPATH#${VLESS_WSPATH}#g" /tmp/config.json
sed -i "s#VMESS_WSPATH#${VMESS_WSPATH}#g; s#VLESS_WSPATH#${VLESS_WSPATH}#g" /tmp/nginx.conf

mv /tmp/config.json /etc/xray/config.json
mv /tmp/nginx.conf /etc/nginx/nginx.conf

exec "$@"