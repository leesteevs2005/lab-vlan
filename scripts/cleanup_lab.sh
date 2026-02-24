#!/bin/bash

# Script para limpar a configuração do laboratório de redes com VLANs
# Autor: Manus AI

set -e

# Cores para output
GREEN=\'\\033[0;32m\'
BLUE=\'\\033[0;34m\'
RED=\'\\033[0;31m\'
NC=\'\\033[0m\' # No Color

echo -e "${BLUE}--- Iniciando Limpeza do Laboratório de VLANs ---${NC}"

# Função para remover Network Namespaces
remove_netns() {
    if sudo ip netns pids $1 &>/dev/null; then
        echo -e "${GREEN}Removendo Network Namespace: $1${NC}"
        sudo ip netns del $1
    fi
}

# Remover Network Namespaces
remove_netns admin_host
remove_netns vendas_host
remove_netns ti_host
remove_netns convidados_host
remove_netns router

# Remover Linux Bridge
if sudo ip link show br_vlan &>/dev/null; then
    echo -e "${GREEN}Removendo Linux Bridge: br_vlan${NC}"
    sudo ip link set br_vlan down
    sudo ip link del br_vlan
fi

# Remover veth pairs restantes (se houver)
# Geralmente são removidos automaticamente com os namespaces, mas é bom garantir
for i in $(sudo ip link show type veth | grep -oP "veth_\w+_br"); do
    echo -e "${GREEN}Removendo veth pair: $i${NC}"
    sudo ip link del $i
done

# Descarregar módulo 8021q se não estiver em uso por outros processos
if lsmod | grep -q 8021q; then
    echo -e "${GREEN}Descarregando módulo 8021q...${NC}"
    sudo modprobe -r 8021q || true
fi

echo -e "${BLUE}--- Limpeza do Laboratório Concluída! ---${NC}"
