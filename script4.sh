#!/bin/bash
# Script 4: Log File Analyzer
# Author: Your Name
# Description: Counts keyword occurrences in a log file

LOGFILE=$1
KEYWORD=${2:-"error"}   # Default keyword = error
COUNT=0

echo "======================================"
echo " Log File Analyzer"
echo "======================================"

# -------- CHECK FILE --------
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File not found!"
    echo "Usage: ./script4.sh <logfile> [keyword]"
    exit 1
fi

echo "Analyzing file: $LOGFILE"
echo "Keyword: $KEYWORD"
echo "--------------------------------------"

# -------- READ FILE LINE BY LINE --------
while IFS= read -r LINE
do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# -------- OUTPUT --------
echo "Total occurrences of '$KEYWORD': $COUNT"
echo "--------------------------------------"

echo "Last 5 matching lines:"
grep -i "$KEYWORD" "$LOGFILE" | tail -5

echo "======================================"
