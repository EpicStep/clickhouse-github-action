#!/bin/sh

# renovate: datasource=docker depName=clickhouse/clickhouse-server
INPUT_VERSION="${INPUT_VERSION:-26.11.23.9@sha256:2a9c32a8ec9f899200b2a7def69829d895274f26bf2651e6c1a6e8970fcda3e7}"
INPUT_BIND_NATIVE="${INPUT_BIND_NATIVE:-9000}"
INPUT_BIND_HTTP="${INPUT_BIND_HTTP:-8123}"

echo "Starting ClickHouse"
docker run --name clickhouse -e CLICKHOUSE_SKIP_USER_SETUP=1 -p "$INPUT_BIND_NATIVE":9000 -p "$INPUT_BIND_HTTP":8123 -d clickhouse/clickhouse-server:"$INPUT_VERSION"
