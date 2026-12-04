
#!/bin/bash

# Author: Yash Sharma | Roll Number: 2601730052

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Yash Sharma"
echo "Roll Number: 2601730052"
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU INFORMATION"
echo "CPU Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

CORES=$(lscpu -p=CORE,SOCKET | awk -F, '!/^#/ {print $1 "," $2}' | sort -u | wc -l)
echo "Number of Cores: $CORES"

echo "------------------------------------------"
echo "MEMORY INFORMATION"

free -h | awk '/^Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'

echo "------------------------------------------"
echo "TOP 3 PROCESSES BY CPU USAGE"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo "------------------------------------------"
echo "Report generated successfully."
echo "=========================================="

