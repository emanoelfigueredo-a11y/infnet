#!/bin/bash

# ==============================================================================
# Script: setup_kali.sh
# Objetivo: Automatizar a preparação do ambiente Kali Linux para laboratório
# Autor: EF
# Data: 25/02/2026
# ==============================================================================

# -- Configuracoes globais --
ARQUIVO_LOG=""

# --- FUNÇÕES AUXILIARES ---

# Esse comando limpa o log antigo se ele existir, para começar do zero
> "$ARQUIVO_LOG"

log_msg() {
    local mensagem="$1"
    local timestamp=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$timestamp] $mensagem" | tee -a "$ARQUIVO_LOG"
}

print_header() {
    local titulo="$1"
    echo "" | tee -a "$ARQUIVO_LOG"
    echo "============================================================" | tee -a "$ARQUIVO_LOG"
    echo "   $titulo" | tee -a "$ARQUIVO_LOG"
    echo "============================================================" | tee -a "$ARQUIVO_LOG"
}

check_status() {
    # $? captura o status do último comando (0 = sucesso, diferente de 0 = erro)
    if [ $? -eq 0 ]; then
        log_msg "[SUCESSO] Etapa concluída."
    else
        log_msg "[ERRO] Houve uma falha na etapa anterior."
    fi
}



