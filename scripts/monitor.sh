#!/bin/bash

# ==========================================
# DEVOPS SERVER MONITORING SCRIPT
# ==========================================

# Project directory
PROJECT_DIR="/home/yuvraj-dalvi/devops-project"

# Log directory
LOG_DIR="$PROJECT_DIR/logs"

# Log file
LOG_FILE="$LOG_DIR/monitor.log"

# Create log directory if it does not exist
mkdir -p "$LOG_DIR"

# Current timestamp
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

echo "======================================" | tee -a "$LOG_FILE"
echo "Monitoring Time: $TIMESTAMP" | tee -a "$LOG_FILE"

# ==========================================
# 1. APPLICATION HEALTH CHECK
# ==========================================

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
http://127.0.0.1/health)

if [ "$HTTP_STATUS" = "200" ]; then
    echo "Application Status: HEALTHY" | tee -a "$LOG_FILE"
else
    echo "WARNING: Application is DOWN" | tee -a "$LOG_FILE"
fi

# ==========================================
# 2. CPU USAGE
# ==========================================

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | \
awk '{print 100 - $8}')

echo "CPU Usage: $CPU_USAGE%" | tee -a "$LOG_FILE"

# ==========================================
# 3. MEMORY USAGE
# ==========================================

MEMORY_USAGE=$(free | awk '/Mem:/ {
    printf "%.2f", $3/$2 * 100
}')

echo "Memory Usage: $MEMORY_USAGE%" | tee -a "$LOG_FILE"

# ==========================================
# 4. DISK USAGE
# ==========================================

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}')

echo "Disk Usage: $DISK_USAGE" | tee -a "$LOG_FILE"

# ==========================================
# 5. WARNING THRESHOLDS
# ==========================================

if awk -v cpu="$CPU_USAGE" 'BEGIN {exit !(cpu > 80)}'; then
    echo "WARNING: High CPU Usage!" | tee -a "$LOG_FILE"
fi

if awk -v mem="$MEMORY_USAGE" 'BEGIN {exit !(mem > 80)}'; then
    echo "WARNING: High Memory Usage!" | tee -a "$LOG_FILE"
fi

DISK_NUMBER=${DISK_USAGE%\%}

if [ "$DISK_NUMBER" -gt 80 ]; then
    echo "WARNING: High Disk Usage!" | tee -a "$LOG_FILE"
fi

echo "Monitoring Completed" | tee -a "$LOG_FILE"
echo "======================================" | tee -a "$LOG_FILE"
