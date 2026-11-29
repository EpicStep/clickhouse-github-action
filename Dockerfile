FROM docker:29.10.1-cli@sha256:4e60c31615e83523afbb59773b25d055c0da9edcd5f80a4c6a6eebad49de1a25

COPY start-clickhouse.sh /start-clickhouse.sh
RUN chmod +x /start-clickhouse.sh

ENTRYPOINT ["/start-clickhouse.sh"]