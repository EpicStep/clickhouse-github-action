#!/bin/sh

# renovate: datasource=docker depName=clickhouse/clickhouse-server
INPUT_VERSION="${INPUT_VERSION:-26.12.6.9@sha256:f6cfd40b6becef3de88dd7e678409711d76f63baa4756b541e49ee50f64896c2}"
INPUT_BIND_NATIVE="${INPUT_BIND_NATIVE:-9000}"
INPUT_BIND_HTTP="${INPUT_BIND_HTTP:-8123}"

echo "Starting ClickHouse"
docker run --name clickhouse -e CLICKHOUSE_SKIP_USER_SETUP=1 -p "$INPUT_BIND_NATIVE":9000 -p "$INPUT_BIND_HTTP":8123 -d clickhouse/clickhouse-server:"$INPUT_VERSION"
