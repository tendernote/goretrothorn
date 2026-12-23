#!/usr/bin/env bash
set -e
TAG="bright-canyon-cosmic-delta"
LIB="lasting-ledger.a"
URL="https://github.com/tendernote/goretrothorn/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ -O2 -std=c++17 -pthread main.cpp vivid_beacon.cpp "$LIB" -o app && ./app
