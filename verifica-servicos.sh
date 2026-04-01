#!/bin/bash
# Verifica se serviços estão rodando

SERVICOS=("nginx" "mysql" "ssh" "fail2ban")

echo "=============================="
echo "  STATUS DOS SERVIÇOS"
echo "=============================="

for SERVICO in "${SERVICOS[@]}"; do
    if systemctl is-active --quiet $SERVICO; then
        echo "  ✅ $SERVICO: RODANDO"
    else
        echo "  ❌ $SERVICO: PARADO"
    fi
done

echo "=============================="
