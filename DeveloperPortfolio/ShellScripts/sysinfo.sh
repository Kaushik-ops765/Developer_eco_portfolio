#!/bin/bash
# Author: Kaushik Shankar Hansdah

echo "=============================================="
echo " Name: Kaushik Shankar Hansdah | Roll No: 2601420032 | Date: 4 Dec 2026"
echo "=============================================="

echo "--- CPU ---"
echo "Model : $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "Cores : $(nproc)"

echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "\nUsed : " $3}'

echo "--- Top 3 processes by CPU ---"
ps aux | sort -nrk 3 | head -3 | awk '{print $11 " (PID " $2 ") CPU: " $3 "%"}'

echo "=============================================="
echo "Report generated successfully."
