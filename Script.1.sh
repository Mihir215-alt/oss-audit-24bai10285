#!/bin/bash
# Script 1: MySQL System Identity Report
STUDENT_NAME="Mihir Rana"
SOFTWARE="MySQL Database Server"

KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
CURRENT_DATE=$(date '+%A, %d %B %Y %H:%M')
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')

echo "============================================================"
echo "        Open Source Audit — $STUDENT_NAME"
echo "        Software: $SOFTWARE (GPL v2)"
echo "============================================================"
echo ""
echo "  Distribution  : $DISTRO"
echo "  Kernel        : $KERNEL"
echo "  User          : $USER_NAME"
echo "  Uptime        : $UPTIME"
echo "  Date/Time     : $CURRENT_DATE"
echo ""

echo "============================================================"
echo "  MySQL License: GNU General Public License v2 (GPLv2)"
echo "  + Commercial licensing available from Oracle"
echo "============================================================"