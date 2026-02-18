#!/bin/bash

echo "=============================="
echo "   SERVER PERFORMANCE STATS"
echo "=============================="
echo "Date & Time: $(date)"
echo

# ---------------- CPU Usage ----------------
echo "🖥️ CPU Usage:"
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
echo "Total CPU Usage: $CPU_USAGE %"
echo

# ---------------- Memory Usage ----------------
echo "🧠 Memory Usage:"
free -m | awk 'NR==2{
    used=$3;
    total=$2;
    printf "Used: %d MB / Total: %d MB (%.2f%%)\n", used, total, used/total*100
}'
echo

# ---------------- Disk Usage ----------------
echo "💽 Disk Usage:"
df -h / | awk 'NR==2{
    printf "Used: %s / Total: %s (%s used)\n", $3, $2, $5
}'
echo

# ---------------- Top Processes ----------------
echo "🔥 Top 5 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo

echo "🔥 Top 5 Processes by Memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo

# ---------------- OS Info ----------------
echo "🧾 OS Version:"
cat /etc/os-release | grep PRETTY_NAME
echo

# ---------------- Uptime & Load ----------------
echo "⏱️ System Uptime & Load Average:"
uptime
echo

# ---------------- Logged-in Users ----------------
echo "👥 Logged-in Users:"
who
echo

# ---------------- Failed Login Attempts ----------------
echo "❌ Failed Login Attempts (last 5):"
sudo lastb | head -n 5
echo

echo "=============================="
echo "      END OF REPORT"
echo "=============================="

