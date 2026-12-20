#!/usr/bin/env bash
#
# 00-recon-nmap.sh — Reconhecimento do alvo antes dos ataques
# Uso: ./00-recon-nmap.sh <IP_DO_ALVO>
# Ex.: ./00-recon-nmap.sh 192.168.56.102
#
set -euo pipefail

ALVO="${1:-192.168.56.102}"
SAIDA="docs/nmap-metasploitable.txt"

echo "[*] Iniciando reconhecimento de $ALVO ..."
echo "[*] Varredura de portas, serviços e versoes (pode demorar alguns minutos)"

nmap -sV -p- "$ALVO" -oN "$SAIDA"

echo
echo "[+] Concluido. Resultado salvo em: $SAIDA"
echo "[+] Procure por: 21/ftp  80/http  139,445/smb"
