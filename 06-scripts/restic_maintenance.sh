#!/bin/bash

AUTO="$HOME/backup-automation"
REPO="s3:http://192.168.20.4:9000/automation-small"
LOG="$HOME/results/automation/restic"

mkdir -p "$LOG" || exit 1

unset RESTIC_PASSWORD RESTIC_PASSWORD_COMMAND AWS_SESSION_TOKEN

exec >> "$LOG/maintenance.log" 2>&1

echo "Start: $(date)"

source "$AUTO/credentials/restic.env" || exit 1
flock -n -E 99 "$AUTO/restic.lock" \
    /usr/local/bin/restic -r "$REPO" \
    forget --tag automation --keep-last 5 "$@"
RESULT=$?

if [ "$RESULT" -eq 99 ]; then
    echo "Status: SKIPPED"
elif [ "$RESULT" -eq 0 ]; then
    echo "Status: SUCCESS"
else
    echo "Status: FAILED"
fi

echo "Exit code: $RESULT"
echo "End: $(date)"

exit "$RESULT"
