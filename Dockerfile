FROM nginx:1.27-alpine
# Audio and the original pages come from the archive
COPY site.tar.part-* /tmp/
RUN cat /tmp/site.tar.part-* > /tmp/site.tar \
 && rm -rf /usr/share/nginx/html/* \
 && tar -xf /tmp/site.tar -C /usr/share/nginx/html \
 && rm -f /tmp/site.tar*
# Current pages (edit these): pages/<id>.html is served at /<id>
COPY pages/ /tmp/pages/
RUN cd /tmp/pages && for f in *.html; do n="${f%.html}"; \
      case "$n" in index|404) cp "$f" "/usr/share/nginx/html/$f" ;; \
      *) mkdir -p "/usr/share/nginx/html/$n" && cp "$f" "/usr/share/nginx/html/$n/index.html" ;; esac; \
    done && rm -rf /tmp/pages && chmod -R a+rX /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
