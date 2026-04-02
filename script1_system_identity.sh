#!/bin/bash
# =============================================================================
# Script 1: System Identity Report
# Author: Saksham Singh | Roll No: 24BAI10949
# Course: Open Source Software | Chosen Software: Git
# Description: Displays a formatted welcome/identity screen for the Linux system
#              along with the open-source license covering the OS.
# =============================================================================

# --- Student Info ---
STUDENT_NAME="Saksham Singh"
ROLL_NUMBER="24BAI10949"
SOFTWARE_CHOICE="Git"

# --- Gather System Information using command substitution ---
KERNEL=$(uname -r)                          # Kernel version (e.g., 5.15.0-91-generic)
DISTRO=$(lsb_release -ds 2>/dev/null || cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')
USER_NAME=$(whoami)                         # Current logged-in username
HOME_DIR=$HOME                              # Home directory of current user
UPTIME=$(uptime -p)                         # Human-readable uptime (e.g., up 2 hours)
CURRENT_DATE=$(date '+%A, %d %B %Y')        # Formatted date (e.g., Monday, 01 January 2025)
CURRENT_TIME=$(date '+%H:%M:%S')            # Current time in HH:MM:SS format
HOSTNAME=$(hostname)                        # System hostname

# --- The Linux kernel (which this OS runs on) is licensed under GPL v2 ---
OS_LICENSE="GNU General Public License version 2 (GPL v2)"

# --- Display the identity report ---
echo "============================================================"
echo "         OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT        "
echo "============================================================"
echo ""
echo "  Student   : $STUDENT_NAME ($ROLL_NUMBER)"
echo "  Software  : $SOFTWARE_CHOICE"
echo ""
echo "------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "------------------------------------------------------------"
echo "  Hostname         : $HOSTNAME"
echo "  Distribution     : $DISTRO"
echo "  Kernel Version   : $KERNEL"
echo "  Logged-in User   : $USER_NAME"
echo "  Home Directory   : $HOME_DIR"
echo "  System Uptime    : $UPTIME"
echo "  Date             : $CURRENT_DATE"
echo "  Time             : $CURRENT_TIME"
echo ""
echo "------------------------------------------------------------"
echo "  LICENSE INFORMATION"
echo "------------------------------------------------------------"
echo "  This system runs on the Linux kernel."
echo "  The Linux kernel is covered by:"
echo "  $OS_LICENSE"
echo ""
echo "  GPL v2 guarantees users the freedom to use, study,"
echo "  modify, and distribute the software. Any modified"
echo "  version must also be released under GPL v2."
echo "============================================================"
