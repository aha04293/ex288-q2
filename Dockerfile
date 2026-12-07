FROM registry.access.redhat.com/ubi9/httpd-24:latest

# サイトのコンテンツ（社内の配布サーバーから取得する）
ADD https://raw.githubusercontent.com/aha04293/ex288-q2-assets/main/v2/site.tar.gz /tmp/site.tar.gz

USER 0
RUN tar xzf /tmp/site.tar.gz -C /var/www/html \
 && rm /tmp/site.tar.gz \
 && chgrp -R 0 /var/www/html && chmod -R g=u /var/www/html
USER 1001

EXPOSE 8080
