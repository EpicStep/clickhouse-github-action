#!/bin/sh

# renovate: datasource=docker depName=clickhouse/clickhouse-server
INPUT_VERSION="${INPUT_VERSION:-26.12.1.2964@sha256:09752fcff42ad5e71c0f1f4db2048557633225f81a0b55aa5cdd4b96937cbf45}"
INPUT_BIND_NATIVE="${INPUT_BIND_NATIVE:-9000}"
INPUT_BIND_HTTP="${INPUT_BIND_HTTP:-8123}"

echo "Starting ClickHouse"
docker run --name clickhouse -e CLICKHOUSE_SKIP_USER_SETUP=1 -p "$INPUT_BIND_NATIVE":9000 -p "$INPUT_BIND_HTTP":8123 -d clickhouse/clickhouse-server:"$INPUT_VERSION"
