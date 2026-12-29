#!/bin/bash

set -u
umask 077
export PATH=/usr/local/bin:/usr/bin:/bin

AUTO="$HOME/backup-automation"
LOG="$HOME/results/automation/restic/backup.log"
exec >> "$LOG" 2>&1
echo "Start: $(date '+%Y-%m-%d %H:%M:%S')"
exec 9>"$AUTO/restic.lock"

if ! flock -n 9; then
    echo "Status: SKIPPED - previous job is running"
    exit 1
fi

unset RESTIC_PASSWORD RESTIC_PASSWORD_COMMAND AWS_SESSION_TOKEN
source "$AUTO/credentials/restic.env" || exit 1
cd "$AUTO" || exit 1
if [ ! -d source ]; then
    echo "Status: FAILED - source not found"
    exit 1
fi
/usr/bin/time -f "Backup time: %e seconds" \
    timeout -k 5s 45s \
    restic backup --compression auto \
    --tag automation source
RESULT=$?
if [ "$RESULT" -eq 0 ]; then
    echo "Status: SUCCESS"
else
    echo "Status: FAILED"
fi

echo "Exit code: $RESULT"
echo "End: $(date '+%Y-%m-%d %H:%M:%S')"
exit "$RESULT"
