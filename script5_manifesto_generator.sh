#!/bin/bash
# =============================================================================
# Script 5: The Open Source Manifesto Generator
# Author: Saksham Singh | Roll No: 24BAI10949
# Course: Open Source Software | Chosen Software: Git
# Description: Interactively asks the user three questions and generates a
#              personalised open-source philosophy statement saved to a .txt file.
# =============================================================================

# --- Useful alias-style shorthand (demonstrated via comment and function) ---
# In a real shell session you might define: alias today='date "+%d %B %Y"'
# Here we use a function to achieve the same reusable behaviour:
get_date() {
    date '+%d %B %Y'   # Returns today's date in a readable format
}

# --- Output file: named after the current user for personalisation ---
OUTPUT="manifesto_$(whoami).txt"

echo "============================================================"
echo "     THE OPEN SOURCE MANIFESTO GENERATOR                   "
echo "============================================================"
echo ""
echo "  Answer three questions and I will write your personal"
echo "  open-source philosophy statement."
echo ""
echo "------------------------------------------------------------"

# --- Interactive input using 'read' ---
# Question 1: a tool the user uses daily
read -p "  1. Name one open-source tool you use every day: " TOOL

# Question 2: what freedom means to them in one word
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

# Question 3: something they would build and share freely
read -p "  3. Name one thing you would build and share freely: " BUILD

# --- Capture the current date using our function ---
DATE=$(get_date)

# --- Capture the username for personalisation ---
USERNAME=$(whoami)

echo ""
echo "------------------------------------------------------------"
echo "  Generating your manifesto..."
echo "------------------------------------------------------------"
echo ""

# --- Compose the manifesto paragraph using string concatenation ---
# We build the manifesto line by line and write to the output file using >
# Subsequent lines are appended with >>

# Write the header first (overwrites any existing file)
echo "============================================================" > "$OUTPUT"
echo "  OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Generated for: $USERNAME" >> "$OUTPUT"
echo "  Date: $DATE" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the personalised philosophy paragraph
echo "  Every day, I rely on $TOOL - a tool built not for profit," >> "$OUTPUT"
echo "  but for people. It was written by hands I have never shaken," >> "$OUTPUT"
echo "  shared by minds I have never met, and given to me freely." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  To me, freedom means $FREEDOM. That single word captures" >> "$OUTPUT"
echo "  what open source stands for: the right to see how things work," >> "$OUTPUT"
echo "  the right to improve them, and the right to pass them on." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  One day, I want to build $BUILD and share it with the world" >> "$OUTPUT"
echo "  - not because I have to, but because someone once did the same" >> "$OUTPUT"
echo "  for me. That is the contract at the heart of open source:" >> "$OUTPUT"
echo "  take freely, give back freely." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  I stand on the shoulders of giants. I will try to be one." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  - $USERNAME | $DATE" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"

# --- Display the manifesto to the terminal ---
cat "$OUTPUT"

echo ""
echo "  Manifesto saved to: $OUTPUT"
echo "============================================================"
