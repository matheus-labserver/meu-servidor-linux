#!/bin/bash
# Monitor do servidor

echo "=============================="
echo "  MONITOR DO SERVIDOR"
echo "  $(date '+%d/%m/%Y %H:%M:%S')"
echo "=============================="

# CPU
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
echo "  CPU em uso: $CPU%"

# Memória
MEM_TOTAL=$(free -m | awk 'NR==2{print $2}')
MEM_USADO=$(free -m | awk 'NR==2{print $3}')
MEM_PERCENT=$(echo "scale=1; $MEM_USADO * 100 / $MEM_TOTAL" | bc)
echo "  Memória: ${MEM_USADO}MB / ${MEM_TOTAL}MB (${MEM_PERCENT}%)"

# Disco
DISCO=$(df -h / | awk 'NR==2{print $5}')
echo "  Disco usado: $DISCO"

# Conexões ativas
CONEXOES=$(ss -tn | grep ESTAB | wc -l)
echo "  Conexões ativas: $CONEXOES"

echo "=============================="

