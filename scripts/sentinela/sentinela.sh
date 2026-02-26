#!/bin/bash

# Configuração de diretórios e timestamp
LOG_DIR="./logs"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="$LOG_DIR/sentinela_$TIMESTAMP.txt"

# Cria diretório de logs se não existir
mkdir -p $LOG_DIR

echo "=== INÍCIO DA COLETA: $TIMESTAMP ===" > "$LOG_FILE"

echo -e "\n--- Processos Ativos (Top 10 CPU) ---" >> "$LOG_FILE"
ps aux --sort=-%cpu | head -n 11 >> "$LOG_FILE"

echo -e "\n--- Sockets/Portas em Escuta ---" >> "$LOG_FILE"
ss -tuln >> "$LOG_FILE"

echo -e "\n--- Status de Serviços Críticos (Systemd) ---" >> "$LOG_FILE"
systemctl list-units --type=service --state=running | head -n 20 >> "$LOG_FILE"

echo -e "\n=== FIM DA COLETA ===" >> "$LOG_FILE"

echo "Log gerado em: $LOG_FILE"
