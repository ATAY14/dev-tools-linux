#!/usr/bin/env bash
set -e

mkdir -p reports
REPORT_FILE="reports/server_report.txt"

{
    echo "=== SERVER INFO ==="
    ./scripts/hello_server.sh

    echo ""
    echo "=== SERVICE STATUS ==="
    ./scripts/service_check.sh ssh || true
    ./scripts/service_check.sh nginx || true

    echo ""
    echo "=== DISK USAGE ==="
    df -h /

    echo ""
    echo "=== MEMORY USAGE ==="
    free -h
} > "$REPORT_FILE"

echo "Report saved to $REPORT_FILE"
