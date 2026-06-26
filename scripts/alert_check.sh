#!/bin/bash

ALERT_FILE="../logs/alerts.log"

CPU_THERSHOLD=80
MEM_THERSHOLD=80
DISK_THERSHOLD=90

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2)}' )
MEM=$(free | grep Mem | awk '{print int($3/$2 * 100)}' )
DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}' )

DATE=$(date)

if [ "$CPU" -gt "$CPU_THERSHOLD" ]
then 	
	echo "[$DATE] ALERT: CPU Usage High ($CPU%)" >> "$ALERT_FILE"
fi

if [ "$MEM" -gt "$MEM_THERSHOLD" ]
then
        echo "[$DATE] ALERT: Memory Usage High ($MEM%)" >> "$ALERT_FILE"
fi

if [ "$CPU" -gt "$DISK_THERSHOLD" ]
then
        echo "[$DATE] ALERT: Disk Usage High ($DISK%)" >> "$ALERT_FILE"
fi



