#!/bin/bash

DISK=$(df -h / | awk 'NR==2 {print $5}' )

echo "Disk Usage: $DISK"
