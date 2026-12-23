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

echo "[*] Collecting running processes"

ps aux >"$OUT_DIR/processes.txt" 2>&1

echo "[*] Collecting network sockets"

ss -tulpn >"$OUT_DIR/network_sockets.txt" 2>&1

echo "[*] Collecting recent logins"

if command -v last &>/dev/null; then
    last -n 20 >"$OUT_DIR/recent_logins.txt" 2>&1
else
    echo "last command not installed" >"$OUT_DIR/recent_logins.txt" 2>&1
fi
echo "[*] Collecting system cron jobs"

cat /etc/crontab >"$OUT_DIR/crontab.txt" 2>&1

echo "[*] Collecting recent users"

tail -n 15 /etc/passwd >"$OUT_DIR/recent_users.txt" 2>&1

ARCHIVE=${OUT_DIR}.tar.gz

tar -czf "$ARCHIVE" "$OUT_DIR"  && rm -rf "$OUT_DIR"

echo "[+] Triage complete! Archive saved to: $ARCHIVE"
