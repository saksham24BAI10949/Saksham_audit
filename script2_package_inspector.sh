#!/bin/bash
# =============================================================================
# Script 2: FOSS Package Inspector
# Author: Saksham singh | Roll No: 24BAI10949
# Course: Open Source Software | Chosen Software: Git
# Description: Checks if a given package is installed, prints its version
#              and metadata, then displays a philosophy note using a case statement.
# Usage: ./script2_package_inspector.sh [package-name]
#        Default package is 'git' if none is specified.
# =============================================================================

# --- Set package to first argument, or default to 'git' ---
PACKAGE=${1:-"git"}

echo "============================================================"
echo "         FOSS PACKAGE INSPECTOR                            "
echo "============================================================"
echo "  Inspecting package: $PACKAGE"
echo "------------------------------------------------------------"

# --- Detect whether the system uses apt (Debian/Ubuntu) or rpm (RHEL/Fedora) ---
if command -v dpkg &>/dev/null; then
    PKG_MANAGER="dpkg"
elif command -v rpm &>/dev/null; then
    PKG_MANAGER="rpm"
else
    PKG_MANAGER="unknown"
fi

# --- Check if the package is installed, using appropriate tool ---
INSTALLED=false

if [ "$PKG_MANAGER" = "dpkg" ]; then
    # dpkg -l lists installed packages; grep for exact match
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        INSTALLED=true
        echo "  Status  : INSTALLED"
        echo ""
        echo "  Package Details:"
        # Extract version and description from dpkg
        dpkg -l "$PACKAGE" | grep "^ii" | awk '{print "  Version : " $3}'
        dpkg -l "$PACKAGE" | grep "^ii" | awk '{$1=$2=$3=$4=""; print "  Summary :" $0}'
    fi
elif [ "$PKG_MANAGER" = "rpm" ]; then
    # rpm -q returns 0 if package is found
    if rpm -q "$PACKAGE" &>/dev/null; then
        INSTALLED=true
        echo "  Status  : INSTALLED"
        echo ""
        echo "  Package Details:"
        # rpm -qi gives detailed info; filter for Version, License, Summary
        rpm -qi "$PACKAGE" | grep -E "^Version|^License|^Summary"
    fi
fi

# --- If package not found by either method ---
if [ "$INSTALLED" = false ]; then
    echo "  Status  : NOT INSTALLED"
    echo ""
    echo "  Tip: Try installing it with:"
    if [ "$PKG_MANAGER" = "dpkg" ]; then
        echo "       sudo apt install $PACKAGE"
    elif [ "$PKG_MANAGER" = "rpm" ]; then
        echo "       sudo dnf install $PACKAGE"
    fi
fi

echo ""
echo "------------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "------------------------------------------------------------"

# --- Case statement: print a philosophy note based on the package name ---
case $PACKAGE in
    git)
        echo "  Git: Born from necessity — Linus Torvalds built it in days"
        echo "  when proprietary version control failed the Linux kernel"
        echo "  project. Git is now the backbone of modern software collaboration."
        ;;
    apache2 | httpd)
        echo "  Apache: The web server that built the open internet."
        echo "  A patchwork of fixes from volunteers that became the"
        echo "  most widely used web server in history."
        ;;
    mysql | mariadb)
        echo "  MySQL/MariaDB: Open source at the heart of millions of apps."
        echo "  MariaDB was forked by the community when Oracle acquired MySQL"
        echo "  — a reminder that forks keep software truly free."
        ;;
    firefox)
        echo "  Firefox: A nonprofit's stand for an open, private web."
        echo "  Born from the ashes of Netscape, it proved that community"
        echo "  development could compete with corporate giants."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris who just wanted to watch"
        echo "  video over their campus network. It now plays everything"
        echo "  and runs on every platform — freely."
        ;;
    python3 | python)
        echo "  Python: A language shaped entirely by community consensus."
        echo "  Its PSF license and open development model made it the"
        echo "  world's most popular programming language."
        ;;
    *)
        # Default case for any other package
        echo "  $PACKAGE is part of the open-source ecosystem — software"
        echo "  built openly, shared freely, and improved collectively."
        echo "  Every open-source tool stands on the shoulders of giants."
        ;;
esac

echo "============================================================"
