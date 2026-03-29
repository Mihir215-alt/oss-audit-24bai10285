#!/bin/bash
# Script 3: MySQL Process and Service Auditor

echo "==============================================="
echo "  MySQL Server — Process & Service Check"
echo "  Date: $(date '+%d %B %Y %H:%M')"
echo "==============================================="

echo "1. Checking MySQL service status..."
if systemctl is-active --quiet mysql >/dev/null 2>&1; then
    echo "   [RUNNING] MySQL service is active"
    systemctl status mysql --no-pager -l | head -3
else
    echo "   [STOPPED] MySQL service inactive"
fi

echo ""
echo "2. Active MySQL processes..."
ps aux | grep mysql | grep -v grep | head -3
if [ $? -eq 0 ]; then
    echo "   [FOUND] MySQL processes running"
else
    echo "   [NONE] No MySQL processes found"
fi

echo ""
echo "3. MySQL socket location..."
if [ -S /var/run/mysqld/mysqld.sock ]; then
    echo "   MySQL socket: /var/run/mysqld/mysqld.sock (ACTIVE)"
    ls -l /var/run/mysqld/mysqld.sock
else
    echo "   MySQL socket: Not found (service likely stopped)"
fi

echo ""
echo "==============================================="
echo "MySQL runs as 'mysql' user with systemd control"
echo "==============================================="