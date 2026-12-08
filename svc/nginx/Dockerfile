FROM nginx:1.30-alpine

RUN apk add --no-cache inotify-tools curl

COPY --from=upstream svc/nginx/*.sh /

COPY entrypoint.sh nginx.conf.j2 /
RUN chmod +x /*.sh

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s \
  CMD curl -f "http://127.0.0.1/connectivitycheck"

ENTRYPOINT ["/entrypoint.sh"]

