
#!/bin/bash
# Author: Prachi
# Purpose: Generate system information report

echo "========================================"
echo "       SYSTEM INFORMATION REPORT"
echo "========================================"

# Name, roll number and current date
echo "Name: Prachi"
echo "Roll Number: 2601010128"
echo "Date: 4 Dec 2026"
echo ""

# CPU information
echo "----------- CPU INFORMATION -----------"
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {print $2; exit}' | xargs)
CPU_CORES=$(nproc)

echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"
echo ""

# Memory information
echo "----------- MEMORY INFORMATION --------"
free -h | awk '/Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'
echo ""

# Top 3 processes by CPU usage
echo "----------- TOP 3 PROCESSES -----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "========================================"
echo "Report generated successfully."
echo "========================================"
