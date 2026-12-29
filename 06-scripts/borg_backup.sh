#!/bin/bash

set -u
umask 077

export PATH=/usr/local/bin:/usr/bin:/bin

AUTO="$HOME/backup-automation"
REPO="ssh://com@192.168.20.4/srv/borg/automation/small"
LOG="$HOME/results/automation/borg/backup.log"

unset BORG_PASSPHRASE BORG_PASSPHRASE_FD

export BORG_PASSCOMMAND="cat $AUTO/credentials/borg.pass"
export BORG_RSH="ssh -i $HOME/.ssh/borg_automation -o IdentitiesOnly=yes -o BatchMode=yes -o ControlPath=none -o IdentityAgent=none -o ConnectTimeout=10"

exec >> "$LOG" 2>&1

echo "Start: $(date '+%Y-%m-%d %H:%M:%S')"

exec 9>"$AUTO/borg.lock"

if ! flock -n 9; then
    echo "Status: SKIPPED - previous job is running"
    exit 1
fi

cd "$AUTO" || exit 1

if [ ! -d source ]; then
    echo "Status: FAILED - source not found"
    exit 1
fi

ARCHIVE="auto-$(date '+%Y%m%d-%H%M%S')"

echo "Archive: $ARCHIVE"

/usr/bin/time -f "Backup time: %e seconds" \
    timeout -k 5s 45s \
    borg create --stats --compression zstd,3 \
    "$REPO::$ARCHIVE" source

RESULT=$?

if [ "$RESULT" -eq 0 ]; then
    echo "Status: SUCCESS"
else
    echo "Status: FAILED"
fi

echo "Exit code: $RESULT"
echo "End: $(date '+%Y-%m-%d %H:%M:%S')"

exit "$RESULT"
