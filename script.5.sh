#!/bin/bash
# Script 5: MySQL Open Source Manifesto

echo "============================================"
echo "  MySQL — Open Source Database Manifesto"
echo "============================================"
echo ""
echo "Answer 3 questions for your personal manifesto:"
echo ""

read -p "1. Favorite MySQL use case (web/library/etc): " USECASE
read -p "2. One word for 'open source' to you: " WORD
read -p "3. Database project you want to build: " PROJECT

AUTHOR=$(whoami)
DATE=$(date '+%d %B %Y')
OUTPUT="mysql_manifesto_${AUTHOR}.txt"

cat > "$OUTPUT" << EOF
========================================
      MY MySQL OPEN SOURCE MANIFESTO
========================================
Author   : $AUTHOR
Date     : $DATE
Database : MySQL Community Edition (GPLv2)

I use MySQL every day for $USECASE projects.
To me, open source means $WORD.

MySQL is GPL v2 licensed, meaning anyone can:
- Study its code completely
- Modify for their needs  
- Share improvements freely

One day I will build $PROJECT and share it
freely — just like MySQL shares database
power with students and developers worldwide.

MySQL proves: Great technology should be
open, reliable, and available to everyone.

Signed: $AUTHOR | $DATE
========================================
EOF

echo ""
echo "[SAVED] Your manifesto: $OUTPUT"
echo "--- Preview ---"
cat "$OUTPUT"