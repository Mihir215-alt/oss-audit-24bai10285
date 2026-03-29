#!/bin/bash
# Script 2: MySQL Package Inspector

echo "============================================"
echo "   MySQL Server Package Inspector"
echo "============================================"

if command -v dpkg &>/dev/null; then
    PACKAGE_MANAGER="apt/dpkg"
    PACKAGE="mysql-server"
elif command -v rpm &>/dev/null; then
    PACKAGE_MANAGER="rpm/dnf"
    PACKAGE="mysql-server"
else
    echo "[ERROR] No supported package manager found"
    exit 1
fi

echo "Package Manager: $PACKAGE_MANAGER"
echo ""

if dpkg -l | grep -q "^ii.*mysql-server"; then
    echo "[INSTALLED] MySQL Server detected"
    echo "--- Installed MySQL Packages ---"
    dpkg -l | grep "mysql" | awk '{print $2, $3}' | head -5
elif rpm -q mysql-server &>/dev/null; then
    echo "[INSTALLED] MySQL Server via RPM"
    rpm -qi mysql-server | grep -E 'Version|License'
else
    echo "[NOT FOUND] MySQL Server package not installed"
fi

echo ""
echo "============================================"
echo "MySQL uses GPL v2 for Community Edition"
echo "Oracle offers commercial licensing too"
echo "============================================"