#!/bin/bash

log_msg() {
    local mensagem="$1"
    local timestamp=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$timestamp] $mensagem"
}


if [ ! -d "~/lab_backups" ]; then
	mkdir ~/lab_backups
fi

tar -czvf  ~/lab_backups/backup_TP1.tar.gz  ~/lab_workspace
log_msg "Ambiente compacatado em ~/lab_backups"

