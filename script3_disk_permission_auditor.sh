#!/bin/bash
# =============================================================================
# Script 3: Disk and Permission Auditor
# Author: Saksham singh | Roll No: 24BAI10949
# Course: Open Source Software | Chosen Software: Git
# Description: Loops through key system directories, reports their permissions,
#              owner/group, and disk usage. Also checks Git's config directory.
# =============================================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share/doc")

echo "============================================================"
echo "         DISK AND PERMISSION AUDITOR                       "
echo "============================================================"
echo ""
echo "  Auditing core system directories..."
echo "------------------------------------------------------------"
printf "  %-20s %-20s %-10s\n" "Directory" "Permissions/Owner" "Size"
printf "  %-20s %-20s %-10s\n" "---------" "-----------------" "----"
echo ""

# --- For loop: iterate over each directory in the DIRS array ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # ls -ld shows directory details; awk extracts permissions, owner, group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3 "/" $4}')
        # du -sh gives human-readable size; 2>/dev/null suppresses permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "  %-20s %-12s %-8s %-10s\n" "$DIR" "$PERMS" "$OWNER" "$SIZE"
    else
        # Directory does not exist on this system
        printf "  %-20s %s\n" "$DIR" "[does not exist on this system]"
    fi
done

echo ""
echo "------------------------------------------------------------"
echo "  GIT CONFIGURATION DIRECTORY CHECK"
echo "------------------------------------------------------------"

# --- Check if Git's system-wide config directory exists ---
GIT_CONFIG_DIR="/etc/gitconfig"
GIT_SYSTEM_DIR="/usr/share/git-core"

for GIT_PATH in "$GIT_CONFIG_DIR" "$GIT_SYSTEM_DIR"; do
    if [ -e "$GIT_PATH" ]; then
        # Get permissions and owner for the Git path
        GIT_PERMS=$(ls -ld "$GIT_PATH" | awk '{print $1, $3, $4}')
        echo "  Found   : $GIT_PATH"
        echo "  Details : $GIT_PERMS"
        echo ""
    else
        echo "  Not found: $GIT_PATH (Git may not be installed or path differs)"
        echo ""
    fi
done

# --- Check user-level Git config ---
USER_GIT_CONFIG="$HOME/.gitconfig"
if [ -f "$USER_GIT_CONFIG" ]; then
    GIT_USER_PERMS=$(ls -l "$USER_GIT_CONFIG" | awk '{print $1, $3, $4}')
    echo "  User Git Config : $USER_GIT_CONFIG"
    echo "  Permissions     : $GIT_USER_PERMS"
    echo ""
    echo "  Contents preview (first 5 lines):"
    head -5 "$USER_GIT_CONFIG" | sed 's/^/    /'
else
    echo "  No user-level .gitconfig found at $USER_GIT_CONFIG"
fi

echo ""
echo "------------------------------------------------------------"
echo "  WHY PERMISSIONS MATTER IN OPEN SOURCE"
echo "------------------------------------------------------------"
echo "  File permissions are the first line of security on Linux."
echo "  Open-source tools like Git store configs at /etc/gitconfig"
echo "  (root-owned, world-readable) and ~/.gitconfig (user-owned)."
echo "  This separation ensures system-wide settings are protected"
echo "  while users retain control over their own configuration."
echo "============================================================"
