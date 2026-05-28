#!/bin/bash
VERDE='\033[0;32m'
VERMELHO='\033[0;31m'
SEM_COR='\033[0m'

echo "===================================================="
echo "  VALIDANDO AMBIENTE COMPUTACIONAL - IFTO / UAB     "
echo "===================================================="

echo -n "[Passo 3] Verificando versão do Ubuntu... "
if lsb_release -d | grep -q "Ubuntu 24.04"; then
    echo -e "${VERDE}OK (Ubuntu 24.04 detectado)${SEM_COR}"
else
    echo -e "${VERMELHO}AVISO: Não detectou Ubuntu 24.04 (Versão atual: $(lsb_release -d | cut -f2))${SEM_COR}"
fi

echo -n "[Passo 4] Verificando usuário... "
if [ "$USER" = "uab" ]; then
    echo -e "${VERDE}OK (Operando como 'uab')${SEM_COR}"
else
    echo -e "${VERMELHO}FALHA: Usuário atual é $USER e deveria ser uab${SEM_COR}"
fi

echo -n "[Passo 5] Verificando Node.js v20... "
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
if command -v node >/dev/null 2>&1; then
    NODE_VERSION=$(node -v)
    if [[ "$NODE_VERSION" == v20* ]]; then
        echo -e "${VERDE}OK (Node.js $NODE_VERSION ativo)${SEM_COR}"
    else
        echo -e "${VERMELHO}FALHA: Versão errada ($NODE_VERSION). Esperada: v20.x${SEM_COR}"
    fi
else
    echo -e "${VERMELHO}FALHA: Node.js/NVM não encontrado${SEM_COR}"
fi

echo -n "[Passo 5] Verificando Gemini CLI... "
if command -v gemini >/dev/null 2>&1; then
    echo -e "${VERDE}OK${SEM_COR}"
else
    echo -e "${VERMELHO}FALHA: Gemini CLI não encontrada${SEM_COR}"
fi

echo -n "[Passo 5] Verificando Docker... "
if command -v docker >/dev/null 2>&1; then
    if docker ps >/dev/null 2>&1; then
        echo -e "${VERDE}OK (Docker pronto e com permissão)${SEM_COR}"
    else
        echo -e "${VERMELHO}FALHA: Sem permissão no Docker (Rode: newgrp docker)${SEM_COR}"
    fi
else
    echo -e "${VERMELHO}FALHA: Docker não instalado${SEM_COR}"
fi

echo "===================================================="
