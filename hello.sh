#!/bin/bash
# Meu primeiro script

NOME="Matheus"
DATA=$(date +%d/%m/%Y)
HORA=$(date +%H:%M)

echo "=============================="
echo "  Olá, $NOME!"
echo "  Data: $DATA"
echo "  Hora: $HORA"
echo "=============================="
bash# Dá permissão de execução
chmod +x hello.sh

# Executa
./hello.sh
