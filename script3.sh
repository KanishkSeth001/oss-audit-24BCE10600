#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Your Name
# Description: Checks directory size, ownership, and permissions

echo "======================================"
echo " Directory Audit Report"
echo "======================================"

# -------- DIRECTORIES LIST --------
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

# -------- LOOP THROUGH DIRECTORIES --------
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        
        # Get permissions, owner, group
        PERMS=$(ls -ld $DIR | awk '{print $1}')
        OWNER=$(ls -ld $DIR | awk '{print $3}')
        GROUP=$(ls -ld $DIR | awk '{print $4}')
        
        # Get directory size
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        
        echo "$DIR"
        echo "  Permissions : $PERMS"
        echo "  Owner       : $OWNER"
        echo "  Group       : $GROUP"
        echo "  Size        : $SIZE"
        echo "--------------------------------------"
        
    else
        echo "$DIR does not exist"
    fi
done

# -------- VLC CONFIG CHECK --------
echo "Checking VLC configuration directory..."

if [ -d "$HOME/.config/vlc" ]; then
    echo "VLC config directory exists ✅"
    ls -ld "$HOME/.config/vlc"
else
    echo "VLC config directory NOT found ❌"
fi

echo "======================================"
