#!/bin/bash
# Backup profissional com log

DATA=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR=~/backups
LOG_FILE=~/backups/backup.log
RETENCAO=7

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a $LOG_FILE
}

log "Iniciando backup..."

# Backup do site
tar -czf $BACKUP_DIR/site_$DATA.tar.gz /var/www/html/ 2>/dev/null
if [ $? -eq 0 ]; then
    log "✅ Backup do site criado com sucesso!"
else
    log "❌ ERRO ao fazer backup do site!"
fi

# Backup do banco de dados
sudo mysqldump -u root banco_matheus > $BACKUP_DIR/banco_$DATA.sql 2>/dev/null
if [ $? -eq 0 ]; then
    log "✅ Backup do banco criado com sucesso!"
else
    log "❌ ERRO ao fazer backup do banco!"
fi

# Remove backups antigos
find $BACKUP_DIR -name "*.tar.gz" -mtime +$RETENCAO -delete
find $BACKUP_DIR -name "*.sql" -mtime +$RETENCAO -delete
log "🗑️  Backups com mais de $RETENCAO dias removidos!"

log "Backup finalizado!"
echo ""
log "Arquivos em $BACKUP_DIR:"
ls -lh $BACKUP_DIR | tee -a $LOG_FILE
