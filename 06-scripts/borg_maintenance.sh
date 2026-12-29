#!/bin/bash

AUTO="$HOME/backup-automation"
REPO="ssh://com@192.168.20.4/srv/borg/automation/small"
LOG="$HOME/results/automation/borg"

mkdir -p "$LOG" || exit 1

unset BORG_PASSPHRASE BORG_PASSPHRASE_FD
export BORG_EXIT_CODES=legacy
export BORG_PASSCOMMAND="cat $AUTO/credentials/borg.pass"
export BORG_RSH="ssh -i $HOME/.ssh/borg_automation \
-o IdentitiesOnly=yes -o BatchMode=yes -o ControlPath=none \
-o IdentityAgent=none -o ConnectTimeout=10"
exec >> "$LOG/maintenance.log" 2>&1

echo "Start: $(date)"

flock -n -E 99 "$AUTO/borg.lock" \
    /usr/local/bin/borg prune --list \
    --glob-archives 'auto-*' --keep-last 5 "$@" "$REPO"
RESULT=$?

if [ "$RESULT" -eq 99 ]; then
    echo "Status: SKIPPED"
elif [ "$RESULT" -eq 0 ]; then
    echo "Status: SUCCESS"
elif [ "$RESULT" -eq 1 ]; then
    echo "Status: WARNING"
else
    echo "Status: FAILED"
fi

echo "Exit code: $RESULT"
echo "End: $(date)"

exit "$RESULT"
