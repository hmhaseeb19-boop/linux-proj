#!/bin/bash
mkdir -p ~/app/backups
tar -czf ~/app/backups/site_$(date +%Y%m%d_%H%M%S).tar.gz -C ~/app site
ls -t ~/app/backups/site_*.tar.gz | tail -n +6 | xargs -r rm --
