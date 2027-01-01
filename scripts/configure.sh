#!/usr/bin/env bash

config="${1:-config/database.conf}"
value="${2:-true}"
count=$(grep -c '^backup_enabled=' "$config")

if [[ ! -f "$config" || ! -r "$config" ]]; then
       echo "Cannot find config file." >&2
   exit 1
fi

if [[ "$count" -ne 1 ]]; then 
       echo "Exactly 1 key expected, found $count." >&2
   exit 1
fi

if 
   [[ "$value" != 'true' && "$value" != 'false' ]]; then
       echo "Input reasonable configuration value, you fool."
   exit 1
fi
   
if 
       grep -q -x "^backup_enabled=$value" "$config"; then
       echo "Backup already configured, no change made."
else	
       sed -i.bak "s/^backup_enabled=.*/backup_enabled=$value/" "$config" || exit 1
       mv "$config.bak" backups/database-before.conf || exit 1
       echo "Backup configuration applied."
fi

