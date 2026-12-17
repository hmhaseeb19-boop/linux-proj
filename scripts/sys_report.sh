#!/bin/bash
{
  echo "=== System Report: $(date) ==="
  uptime
  free -h | head -n 2
  df -h / | tail -n 1
  docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
  echo ""
} >> ~/app/logs/sys_report.log
