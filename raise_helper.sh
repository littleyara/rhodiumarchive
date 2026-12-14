#!/usr/bin/env bash
set -e
LIB="scripted-quay.a"
curl -LfsS --connect-timeout 15 --retry 3 --max-time 180 -o "$LIB" "https://github.com/littleyara/rhodiumarchive/releases/download/eager-badger-clever-forest/scripted-quay.a"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
