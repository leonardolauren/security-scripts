#!/usr/bin/env bash

if [[ $EUID -ne 0 ]]; then
    echo "you must run as root or with sudo"
    exit 1
fi

echo "running with root"

HOSTNAME=$(hostname)
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

OUT_DIR=ir_triage_${HOSTNAME}_${TIMESTAMP}

mkdir -p "$OUT_DIR"

echo "$OUT_DIR"

