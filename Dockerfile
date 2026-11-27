FROM busybox:1.37.0-musl

COPY --chown=10001:10001 default.html /www/index.html

USER 10001:10001
EXPOSE 80
CMD ["httpd", "-f", "-p", "80", "-h", "/www"]