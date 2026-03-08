#!/bin/bash

ARCHIVE=$1
RESTORE_DIR=$2

if [ -z "$ARCHIVE" ] || [ -z "$RESTORE_DIR" ]; then
    echo "Usage: ./restore.sh backup.tar.gz /restore/location"
    exit 1
fi

mkdir -p "$RESTORE_DIR"

tar -xzf "$ARCHIVE" -C "$RESTORE_DIR"

echo "Restore completed."
