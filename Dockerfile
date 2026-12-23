# The L4 fixture's application (spec §13.4): one static page, served unprivileged on 8080, from the busybox
# lib/versions.lock pins, so a build takes seconds and its scan has little to find.
FROM docker.io/library/busybox:1.38.0@sha256:850f8d5ddea5167d5818f023fbbf809d9dcffc9d3c844e597e26b27b401ab7d5
COPY index.html /www/index.html
USER 65534:65534
EXPOSE 8080
ENTRYPOINT ["httpd", "-f", "-v", "-p", "8080", "-h", "/www"]
