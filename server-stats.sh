#!/usr/bin/env bash
echo Server performance stats
echo -------------------------
top -bn1 | awk '/Cpu/ {print "CPU usage: ", $2, "%"}'
echo -------------------------
echo Disk Usage:
df -k --total | awk '/total/ {printf "Total: %.1fGB / Used: %.1fGB (%.1f%) \n", $2/1024/1024, $3/1024/1024, $5}'
echo -------------------------
echo Memory usage:
free -m | grep "Mem:" -w | awk '{printf "Total: %.1fGiB / Used: %.1fGiB (%.2f%%)\n",$2/1024, $3/1024, $3/$2 * 100, $4/1024^2}'
echo -------------------------
echo Top 5 processes by CPU Usage:
ps aux --sort=-%cpu | head -6 | awk '{print $1 "\t" $2 "\t" $3 "\t" $4 "\t" $11}'
echo -------------------------
echo Top 5 processes by Memory Usage:
ps aux --sort=-%mem | head -6 | awk '{print $1 "\t" $2 "\t" $3 "\t" $4 "\t" $11}'
