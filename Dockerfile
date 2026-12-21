FROM docker:29.10.2-cli@sha256:cc8dfc3346c62e18fef4a763004e6a4a09edbe23c2796b5a531bc416fea27439

COPY start-clickhouse.sh /start-clickhouse.sh
RUN chmod +x /start-clickhouse.sh

ENTRYPOINT ["/start-clickhouse.sh"]