FROM fireflyiii/core:version-6.7.14@sha256:5a79af224db59312f5b67e7e2016598164181341d42aec57acd35fafbca0aaf2

# Add bootstrap script with executable bit at copy-time (no chmod RUN needed)
COPY --chmod=0755 run.sh /usr/local/bin/ha-run.sh
COPY ingress.php /usr/local/lib/firefly-ha-ingress.php

# hadolint ignore=DL3002
# Home Assistant requires root for data directory permissions; run.sh drops to www-data for PHP
USER 0

ENV HA_DATA_DIR=/data/firefly \
    LARAVEL_STORAGE_PATH=/data/firefly/storage \
    APP_DIR=/var/www/html \
    PORT=8080 \
    S6_KEEP_ENV=1

EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/ha-run.sh"]
