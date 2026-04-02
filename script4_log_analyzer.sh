#!/bin/bash
# =============================================================================
# Script 4: Log File Analyzer
# Author: Saksham Singh  | Roll No: 24BAI10949
# Course: Open Source Software | Chosen Software: Git
# Description: Reads a log file line by line, counts occurrences of a keyword,
#              and prints a summary along with the last 5 matching lines.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
#        Example: ./script4_log_analyzer.sh /var/log/syslog error
#        Default keyword is 'error' if not provided.
# =============================================================================

# --- Command-line arguments ---
LOGFILE=$1                      # First argument: path to the log file
KEYWORD=${2:-"error"}           # Second argument: keyword to search (default: 'error')

# --- Counter variable to track how many matching lines are found ---
COUNT=0

echo "============================================================"
echo "         LOG FILE ANALYZER                                  "
echo "============================================================"

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Retry loop: check if file exists and is non-empty ---
# This simulates a do-while pattern using a while loop with a counter
ATTEMPTS=0
MAX_ATTEMPTS=3

while [ ! -f "$LOGFILE" ] || [ ! -s "$LOGFILE" ]; do
    ATTEMPTS=$((ATTEMPTS + 1))

    if [ ! -f "$LOGFILE" ]; then
        echo "  Attempt $ATTEMPTS/$MAX_ATTEMPTS: File '$LOGFILE' not found."
    else
        echo "  Attempt $ATTEMPTS/$MAX_ATTEMPTS: File '$LOGFILE' is empty."
    fi

    # Stop retrying after MAX_ATTEMPTS
    if [ "$ATTEMPTS" -ge "$MAX_ATTEMPTS" ]; then
        echo ""
        echo "  ERROR: Could not access a valid log file after $MAX_ATTEMPTS attempts."
        echo "  Please check the file path and try again."
        exit 1
    fi

    # Wait 1 second before retrying (useful if file is being written)
    echo "  Retrying in 1 second..."
    sleep 1
done

echo "  File     : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo "------------------------------------------------------------"
echo "  Scanning file line by line..."
echo ""

# --- While-read loop: read the log file one line at a time ---
while IFS= read -r LINE; do
    # If the current line contains the keyword (case-insensitive), increment counter
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# --- Print the summary result ---
echo "  RESULT: Keyword '$KEYWORD' found $COUNT time(s) in:"
echo "          $LOGFILE"
echo ""

# --- Print the last 5 matching lines using grep + tail ---
if [ "$COUNT" -gt 0 ]; then
    echo "------------------------------------------------------------"
    echo "  LAST 5 MATCHING LINES:"
    echo "------------------------------------------------------------"
    # grep -i for case-insensitive search, tail -5 to get last 5 matches
    grep -i "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
else
    echo "  No lines matched the keyword '$KEYWORD'."
    echo "  Try a different keyword or check a different log file."
fi

echo ""
echo "------------------------------------------------------------"
echo "  TIP: Common Linux log files to analyze:"
echo "       /var/log/syslog     — General system activity"
echo "       /var/log/auth.log   — Authentication attempts"
echo "       /var/log/kern.log   — Kernel messages"
echo "       git log             — Git's built-in commit history log"
echo "============================================================"
