#!/usr/bin/env bash
# Live preview of the site (drafts included). Works in Codespaces and on your own computer.
if [ -n "$CODESPACE_NAME" ]; then
  hugo server -D --bind 0.0.0.0 --appendPort=false \
    --baseURL "https://${CODESPACE_NAME}-1313.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/"
else
  hugo server -D
fi
