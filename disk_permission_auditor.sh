#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Course: Open Source Software
# auditing some folders to see size and permissions. included python dirs too.

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib/python3" "/etc/python3")

echo "Directory Audit Report"
echo "----------------------"

# loop through the array
for DIR in "${DIRS[@]}"; do
    # check if the directory actually exists first
    if [ -d "$DIR" ]; then
        # used awk to get perms and owner, and cut for size
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1) # dev/null so it doesnt spam permission denied errors

        echo "$DIR => Permissions: $PERMS | Owner: $OWNER | Size: $SIZE"
    else
        echo "$DIR does not exist on this system"
    fi
done

echo ""
# checking my specific software's library dir
echo "Checking Python library directory specifically:"
if [ -d "/usr/lib/python3" ]; then
    echo "The library directory exists! Here are the permissions:"
    ls -ld /usr/lib/python3
else
    echo "Python library folder (/usr/lib/python3) is missing."
fi

echo "----------------------"
echo "Audit complete."
