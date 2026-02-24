#!/bin/bash

# Script para configurar um laboratório de redes com VLANs usando Linux Network Namespaces
# Autor: Manus AI

set -e

# Cores para output
GREEN=\'\\033[0;32m\'
BLUE=\'\\033[0;34m\'
RED=\'\\033[0;31m\'
NC=\'\\033[0m\' # No Color

echo -e "${BLUE}--- Iniciando Configuração do Laboratório de VLANs ---${NC}"

# Função para verificar se o comando foi bem-sucedido
check_command() {
    if [ $? -ne 0 ]; then
        echo -e "${RED}Erro: $1${NC}"
        exit 1
    fi
}

# 1. Limpar qualquer configuração anterior
echo -e "${GREEN}1. Limpando configurações anteriores...${NC}"
sudo ./cleanup_lab.sh
check_command "Falha ao limpar configurações anteriores."

# 2. Criar Network Namespaces (simulando hosts e roteador)
echo -e "${GREEN}2. Criando Network Namespaces...${NC}"
sudo ip netns add admin_host
sudo ip netns add vendas_host
sudo ip netns add ti_host
sudo ip netns add convidados_host
sudo ip netns add router
check_command "Falha ao criar Network Namespaces."

# 3. Criar Linux Bridges (simulando switches)
echo -e "${GREEN}3. Criando Linux Bridges (Switches Virtuais)...${NC}"
sudo ip link add br_vlan type bridge
sudo ip link set br_vlan up
check_command "Falha ao criar bridge br_vlan."

# 4. Criar pares de veth e conectar aos Namespaces e Bridge
echo -e "${GREEN}4. Criando pares de veth e conectando...${NC}"

# admin_host para br_vlan
sudo ip link add veth_admin_br type veth peer name veth_br_admin
sudo ip link set veth_admin_br netns admin_host
sudo ip link set veth_br_admin master br_vlan
sudo ip link set veth_br_admin up

# vendas_host para br_vlan
sudo ip link add veth_vendas_br type veth peer name veth_br_vendas
sudo ip link set veth_vendas_br netns vendas_host
sudo ip link set veth_br_vendas master br_vlan
sudo ip link set veth_br_vendas up

# ti_host para br_vlan
sudo ip link add veth_ti_br type veth peer name veth_br_ti
sudo ip link set veth_ti_br netns ti_host
sudo ip link set veth_br_ti master br_vlan
sudo ip link set veth_br_ti up

# convidados_host para br_vlan
sudo ip link add veth_conv_br type veth peer name veth_br_conv
sudo ip link set veth_conv_br netns convidados_host
sudo ip link set veth_br_conv master br_vlan
sudo ip link set veth_br_conv up

# router para br_vlan (interface tronco)
sudo ip link add veth_router_br type veth peer name veth_br_router
sudo ip link set veth_router_br netns router
sudo ip link set veth_br_router master br_vlan
sudo ip link set veth_br_router up
check_command "Falha ao criar e conectar pares de veth."

# 5. Configurar interfaces dentro dos Namespaces
echo -e "${GREEN}5. Configurando interfaces nos Namespaces...${NC}"

# admin_host (VLAN 10)
sudo ip netns exec admin_host ip link set lo up
sudo ip netns exec admin_host ip link set veth_admin_br up
sudo ip netns exec admin_host ip addr add 192.168.10.10/24 dev veth_admin_br
sudo ip netns exec admin_host ip route add default via 192.168.10.1

# vendas_host (VLAN 20)
sudo ip netns exec vendas_host ip link set lo up
sudo ip netns exec vendas_host ip link set veth_vendas_br up
sudo ip netns exec vendas_host ip addr add 192.168.20.10/24 dev veth_vendas_br
sudo ip netns exec vendas_host ip route add default via 192.168.20.1

# ti_host (VLAN 30)
sudo ip netns exec ti_host ip link set lo up
sudo ip netns exec ti_host ip link set veth_ti_br up
sudo ip netns exec ti_host ip addr add 192.168.30.10/24 dev veth_ti_br
sudo ip netns exec ti_host ip route add default via 192.168.30.1

# convidados_host (VLAN 40)
sudo ip netns exec convidados_host ip link set lo up
sudo ip netns exec convidados_host ip link set veth_conv_br up
sudo ip netns exec convidados_host ip addr add 192.168.40.10/24 dev veth_conv_br
sudo ip netns exec convidados_host ip route add default via 192.168.40.1
check_command "Falha ao configurar interfaces nos hosts."

# 6. Configurar o roteador (router namespace) com sub-interfaces VLAN
echo -e "${GREEN}6. Configurando roteador com sub-interfaces VLAN...${NC}"
sudo ip netns exec router ip link set lo up
sudo ip netns exec router ip link set veth_router_br up

# Habilitar 802.1Q no roteador
sudo ip netns exec router modprobe 8021q || true # Carrega o módulo se não estiver carregado

# Criar sub-interfaces VLAN
sudo ip netns exec router ip link add link veth_router_br name veth_router_br.10 type vlan id 10
sudo ip netns exec router ip link add link veth_router_br name veth_router_br.20 type vlan id 20
sudo ip netns exec router ip link add link veth_router_br name veth_router_br.30 type vlan id 30
sudo ip netns exec router ip link add link veth_router_br name veth_router_br.40 type vlan id 40

# Atribuir IPs aos gateways das VLANs
sudo ip netns exec router ip addr add 192.168.10.1/24 dev veth_router_br.10
sudo ip netns exec router ip addr add 192.168.20.1/24 dev veth_router_br.20
sudo ip netns exec router ip addr add 192.168.30.1/24 dev veth_router_br.30
sudo ip netns exec router ip addr add 192.168.40.1/24 dev veth_router_br.40

# Ativar sub-interfaces
sudo ip netns exec router ip link set veth_router_br.10 up
sudo ip netns exec router ip link set veth_router_br.20 up
sudo ip netns exec router ip link set veth_router_br.30 up
sudo ip netns exec router ip link set veth_router_br.40 up

# Habilitar roteamento IP no roteador
sudo ip netns exec router sysctl -w net.ipv4.ip_forward=1
check_command "Falha ao configurar roteador."

echo -e "${BLUE}--- Configuração do Laboratório Concluída! ---${NC}"
echo "Para testar, use comandos como:"
echo "  sudo ip netns exec admin_host ping 192.168.20.10"
echo "  sudo ip netns exec admin_host ping 192.168.10.1"
e"
e"
