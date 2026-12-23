# Bash Security Scripts

Lightweight bash scripts for linux ir, log triage, system integrity checks, ...

**Prerequisites:** Linux or WSL, Bash, and executable permissions (`chmod +x <script>.sh`).

## Scripts Index

| Script | Description | Requires Root |
| :--- | :--- | :---: |
| [`ir_collector.sh`](./ir_collector.sh) | Collects volatile Linux triage data and packages it into a timestamped `.tar.gz` archive. | Yes |

---
## `ir_collector.sh` — Quick Linux Incident Response Collector

Gets key volatile system artifacts from a Linux host during initial triage and compresses into a single `.tar.gz` for offline analysis.

### Usage
```bash
chmod +x ir_collector.sh
sudo ./ir_collector.sh