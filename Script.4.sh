#!/bin/bash
# Script 4: MySQL Database Explorer
# NOTE: Run with sudo or mysql root access

MYSQL_USER="root"
MYSQL_HOST="localhost"

echo "============================================"
echo "  MySQL Database Explorer Tool"
echo "============================================"

# Check if mysql client exists
if ! command -v mysql &>/dev/null; then
    echo "[ERROR] mysql client not found. Install: sudo apt install mysql-client"
    exit 1
fi

echo "Available MySQL databases:"
mysql -u$MYSQL_USER -h$MYSQL_HOST -e "SHOW DATABASES;" 2>/dev/null | grep -v Database
if [ $? -ne 0 ]; then
    echo ""
    echo "[NOTE] Could not connect to MySQL (wrong credentials?)"
    echo "Try: mysql -u root -p"
fi

echo ""
echo "MySQL version check..."
mysql --version | head -1

echo ""
echo "============================================"
echo "Common databases: information_schema, mysql"
echo "Student projects use custom databases too!"
echo "============================================"