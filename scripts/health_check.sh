#!/bin/bash
DATE=$(date "+%Y-%m-%d %H:%M:%S")
STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/health.txt)
echo "[$DATE] HTTP Status: $STATUS" >> ~/app/logs/health.log
