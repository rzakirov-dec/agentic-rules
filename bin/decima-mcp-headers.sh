#!/bin/sh
# Claude Code headersHelper для MCP-сервера Decima.
# Токен берётся из связки ключей macOS (сервис "decima-api-token"); в файле секрета нет.
# Положить токен:  security add-generic-password -a "$USER" -s decima-api-token -w
token="$(security find-generic-password -a "$USER" -s decima-api-token -w 2>/dev/null)" || exit 1
[ -n "$token" ] || exit 1
printf '{"Authorization": "Bearer %s"}\n' "$token"
