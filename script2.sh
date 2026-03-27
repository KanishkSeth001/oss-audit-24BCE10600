#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Your Name
# Description: Checks if VLC is installed and shows details

PACKAGE="vlc"

echo "======================================"
echo " FOSS Package Inspector"
echo "======================================"

# -------- CHECK INSTALLATION --------
if dpkg -l | grep -q "^ii  $PACKAGE"; then
    echo "$PACKAGE is installed ✅"
    
    echo "--------------------------------------"
    echo "Package Details:"
    
    # Show version, architecture, description
    dpkg -s $PACKAGE | grep -E 'Version|Architecture|Description'
    
else
    echo "$PACKAGE is NOT installed ❌"
    echo "Install using: sudo apt install vlc"
fi

echo "--------------------------------------"

# -------- CASE STATEMENT --------
case $PACKAGE in
    vlc)
        echo "VLC: A powerful open-source media player that can play almost any format."
        ;;
    firefox)
        echo "Firefox: A free and open-source web browser focused on privacy."
        ;;
    git)
        echo "Git: A distributed version control system used by developers."
        ;;
    *)
        echo "Unknown package."
        ;;
esac

echo "======================================"
