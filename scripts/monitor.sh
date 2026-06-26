#!/bin/bash

LOG_FILE="../logs/system_health.log"

echo "==========================================" >> "$LOG_FILE"

echo "Date: $(date)" >> "$LOG_FILE"

bash cpu_check.sh >> "$LOG_FILE"
bash memory_check.sh >> "$LOG_FILE"
bash disk_check.sh >> "$LOG_FILE"
bash uptime_check.sh >> "$LOG_FILE"
bash service_check.sh >> "$LOG_FILE"

bash alert_check.sh

echo "" >> "$LOG_FILE"


