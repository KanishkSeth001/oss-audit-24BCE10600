#!/bin/bash
# Script 1: System Identity Report
# Author: Your Name
# Description: Displays basic system information

# -------- VARIABLES --------
STUDENT_NAME="Kanishk Seth"
SOFTWARE_CHOICE="VLC Media Player"

# -------- SYSTEM INFO --------
KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
DATE=$(date)
DISTRO=$(lsb_release -d | cut -f2)

# -------- OUTPUT --------
echo "======================================"
echo " Open Source Audit — $STUDENT_NAME"
echo "======================================"
echo "Chosen Software : $SOFTWARE_CHOICE"
echo "--------------------------------------"
echo "Kernel Version  : $KERNEL"
echo "Current User    : $USER_NAME"
echo "Home Directory  : $HOME"
echo "Uptime          : $UPTIME"
echo "Current Date    : $DATE"
echo "Distribution    : $DISTRO"
echo "--------------------------------------"
echo "License         : GNU GPL (Open Source)"
echo "======================================"
