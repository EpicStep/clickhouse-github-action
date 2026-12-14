#!/bin/sh

# renovate: datasource=docker depName=clickhouse/clickhouse-server
INPUT_VERSION="${INPUT_VERSION:-26.11.16.15@sha256:c022323edbf6b5ca624226ba3f8b0aa7065ad8ce7ff907f9c66e61c0e7982e5d}"
INPUT_BIND_NATIVE="${INPUT_BIND_NATIVE:-9000}"
INPUT_BIND_HTTP="${INPUT_BIND_HTTP:-8123}"

echo "Starting ClickHouse"
docker run --name clickhouse -e CLICKHOUSE_SKIP_USER_SETUP=1 -p "$INPUT_BIND_NATIVE":9000 -p "$INPUT_BIND_HTTP":8123 -d clickhouse/clickhouse-server:"$INPUT_VERSION"
