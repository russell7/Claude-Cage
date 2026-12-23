#!/bin/sh
# The pristine archive and security pockets differ between amd64 and arm64.
set -eu
stock=/usr/local/lib/cage-ubuntu.sources
sources=/etc/apt/sources.list.d/ubuntu.sources
case "${1:-}" in
  '') cp "$stock" "$sources" ;;
  *) sed -E "s#^URIs: http://(archive|security|ports)[.]ubuntu[.]com/#URIs: $1/#" "$stock" > "$sources" ;;
esac
