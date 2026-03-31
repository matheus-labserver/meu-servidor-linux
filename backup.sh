#!/bin/bash
echo "Iniciando backup..."
tar -czf ~/backups/backup_$(date +%Y%m%d).tar.gz /var/www/html/
echo "Backup concluido!"
