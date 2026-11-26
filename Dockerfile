FROM nginx:1.27-alpine
COPY site.tar.part-* /tmp/
RUN cat /tmp/site.tar.part-* > /tmp/site.tar \
 && rm -rf /usr/share/nginx/html/* \
 && tar -xf /tmp/site.tar -C /usr/share/nginx/html \
 && rm -f /tmp/site.tar*
# Pages kept as plain files so they can be edited without re-uploading the archive
COPY errata/ /usr/share/nginx/html/errata/
RUN chmod -R a+rX /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
