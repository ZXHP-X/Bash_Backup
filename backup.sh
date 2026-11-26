#!/bin/bash
Source="$1"
Destination="$2"
validate_args() {
    if [ -z "$Source" ] || [ -z "$Destination" ]; then
        echo "Usage: $0 <source> <destination>"
        exit 1
    fi

    if [ ! -e "$Source" ]; then
        echo "Error: '$Source' does not exist"
        exit 1
    fi

    if [ ! -d "$Destination" ]; then
        echo "Error: destination '$Destination' is not an existing folder"
        exit 1
    fi
}

create_backup() {
    local name
    name=$(basename "$(realpath "$Source")")
    local archive_path="${Destination%/}/${name}_$(date +%F_%H-%M-%S).tar.gz"

    echo "Archiving '$Source' to '$archive_path'"
    if tar -czf "$archive_path" "$Source"; then
        echo "Backup created: $archive_path"
    else
        echo "Error: backup failed"
        exit 1
    fi
}

validate_args
create_backup
