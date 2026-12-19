#!/usr/bin/env bash
# clear-account-record-linux.sh
# Linux port of Alirezaaliniya/vpn-bypass (Windows PowerShell utility)
# Removes Windscribe's local "expired account" record on Linux.
# Based on Windscribe/Desktop-App source: multipleaccountdetection_posix.cpp
# which stores the record under QSettings(WS_SETTINGS_ORG, "location") key "locationData2".

set -euo pipefail

CONFIG_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/Windscribe/location.conf"
BACKUP_DIR="${BACKUP_DIR:-$PWD/backups}"
KILL_CLIENT=false
NO_BACKUP=false

while [[ $# -gt 0 ]]; do
    case "$1" in
        -KillClient|--kill-client)
            KILL_CLIENT=true
            shift
            ;;
        -NoBackup|--no-backup)
            NO_BACKUP=true
            shift
            ;;
        -BackupDir|--backup-dir)
            BACKUP_DIR="$2"
            shift 2
            ;;
        -h|--help)
            echo "Usage: $0 [-KillClient] [-NoBackup] [-BackupDir DIR]"
            echo "  -KillClient      Terminate running Windscribe processes before clearing."
            echo "  -NoBackup        Skip creating a backup of the config file."
            echo "  -BackupDir DIR   Directory to store backups (default: ./backups)."
            exit 0
            ;;
        *)
            echo "Unknown option: $1" >&2
            exit 1
            ;;
    esac
done

if $KILL_CLIENT; then
    echo "→ Terminating Windscribe processes..."
    pkill -f -i windscribe || true
    sleep 1
fi

if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "✅ Config file not found: $CONFIG_FILE"
    echo "   Windscribe may not be installed, or the record was never created."
    exit 0
fi

if ! grep -qE '^locationData2[[:space:]]*=' "$CONFIG_FILE"; then
    echo "✅ No 'locationData2' key found. Nothing to clean."
    exit 0
fi

echo "→ Found 'locationData2' key in: $CONFIG_FILE"

if ! $NO_BACKUP; then
    mkdir -p "$BACKUP_DIR"
    BACKUP_FILE="$BACKUP_DIR/location.conf.$(date +%Y%m%d-%H%M%S).bak"
    cp "$CONFIG_FILE" "$BACKUP_FILE"
    echo "→ Backup saved to: $BACKUP_FILE"
else
    echo "→ Skipping backup (-NoBackup)."
fi

sed -i '/^locationData2[[:space:]]*=/d' "$CONFIG_FILE"
echo "→ Removed 'locationData2' key."

if grep -qE '^locationData2[[:space:]]*=' "$CONFIG_FILE"; then
    echo "❌ ERROR: 'locationData2' still present after deletion!" >&2
    exit 1
else
    echo "✅ 'locationData2' successfully removed."
fi

echo "🎉 Done. Restart Windscribe to apply the change."
