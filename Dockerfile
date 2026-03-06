FROM nginx:1.27-alpine

ARG VERSION=1.0.0

LABEL org.opencontainers.image.title="demo-app" \
      org.opencontainers.image.description="Minimal demo app for Kargo chapter 6" \
      org.opencontainers.image.version="${VERSION}"

RUN printf '<!DOCTYPE html>\n\
<html>\n\
<head><title>demo-app</title>\n\
<style>body{font-family:sans-serif;text-align:center;padding-top:4em;background:#f5f5f5}\n\
h1{font-size:3em;color:#333}.version{font-size:1.5em;color:#666}</style></head>\n\
<body><h1>demo-app</h1><p class="version">Version: %s</p></body>\n\
</html>\n' "${VERSION}" > /usr/share/nginx/html/index.html

EXPOSE 80
