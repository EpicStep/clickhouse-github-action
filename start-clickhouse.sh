#!/bin/sh

# renovate: datasource=docker depName=clickhouse/clickhouse-server
INPUT_VERSION="${INPUT_VERSION:-26.11.5.8@sha256:32c69c954eaaf66b5a37522f9883b918131f126209caa913af97b81f705d2da9}"
INPUT_BIND_NATIVE="${INPUT_BIND_NATIVE:-9000}"
INPUT_BIND_HTTP="${INPUT_BIND_HTTP:-8123}"

echo "Starting ClickHouse"
docker run --name clickhouse -e CLICKHOUSE_SKIP_USER_SETUP=1 -p "$INPUT_BIND_NATIVE":9000 -p "$INPUT_BIND_HTTP":8123 -d clickhouse/clickhouse-server:"$INPUT_VERSION"
