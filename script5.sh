#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Your Name
# Description: Generates a personal open-source philosophy

echo "======================================"
echo " Open Source Manifesto Generator"
echo "======================================"
echo ""

# -------- USER INPUT --------
read -p "1. Name one open-source tool you use daily: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# -------- VARIABLES --------
DATE=$(date '+%d %B %Y')
USER=$(whoami)
OUTPUT="manifesto_$USER.txt"

# -------- GENERATE MANIFESTO --------
echo "--------------------------------------" > $OUTPUT
echo " Open Source Manifesto" >> $OUTPUT
echo "--------------------------------------" >> $OUTPUT
echo "Date: $DATE" >> $OUTPUT
echo "" >> $OUTPUT

echo "I believe that open source represents $FREEDOM." >> $OUTPUT
echo "In my daily life, I rely on tools like $TOOL, which demonstrate the power of community-driven development." >> $OUTPUT
echo "In the future, I aim to build $BUILD and share it freely with others." >> $OUTPUT
echo "I support the idea that knowledge should be accessible to everyone." >> $OUTPUT

echo "" >> $OUTPUT
echo "— $USER" >> $OUTPUT

# -------- OUTPUT --------
echo ""
echo "Manifesto saved to $OUTPUT"
echo "--------------------------------------"
cat $OUTPUT
echo "======================================"
