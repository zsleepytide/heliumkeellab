#!/usr/bin/env bash
set -e
LIB="bamboo-market.a"
TAG="cosmic-forest-hidden-forest"
REPO="zsleepytide/heliumkeellab"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -o app -std=c++17 -pthread -O2 main.cpp "$LIB" && ./app
