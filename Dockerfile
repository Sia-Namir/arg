FROM nginx:stable-trixie
LABEL maintainer="ifeng <https://t.me/HiaiFeng>"

EXPOSE 80
USER root

ENV UUID=de04add9-5c68-8bab-950c-08cd5320df18 \
    VMESS_WSPATH=/vmess \
    VLESS_WSPATH=/vless \
    XRAY_VERSION=v26.12.22

RUN apt-get update && apt-get install -y --no-install-recommends \
        supervisor \
        wget \
        unzip \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /etc/xray /usr/local/xray /var/log/supervisor /run \
    && wget -q -O /tmp/xray-linux-64.zip "https://github.com/XTLS/Xray-core/releases/download/${XRAY_VERSION}/Xray-linux-64.zip" \
    && unzip -q -o /tmp/xray-linux-64.zip -d /usr/local/xray \
    && chmod +x /usr/local/xray/xray \
    && rm -f /tmp/xray-linux-64.zip

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY nginx.conf /etc/nginx/nginx.conf
COPY config.json /etc/xray/config.json
COPY entrypoint.sh /usr/local/xray/entrypoint.sh

RUN chmod +x /usr/local/xray/entrypoint.sh

ENTRYPOINT ["/usr/local/xray/entrypoint.sh"]
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]