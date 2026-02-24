# Laboratório de Redes com VLANs (Linux Namespaces)

Este projeto simula um ambiente corporativo segmentado por VLANs (Virtual Local Area Networks) utilizando **Linux Network Namespaces**, **Linux Bridges** e **VLAN Tagging (802.1Q)**. O objetivo é demonstrar na prática como a segmentação de rede melhora a segurança, o desempenho e a organização de uma infraestrutura empresarial.

## 🏢 Cenário Empresarial

O laboratório simula uma pequena empresa com quatro departamentos distintos:
1.  **Administrativo (VLAN 10):** Tráfego sensível e restrito.
2.  **Vendas (VLAN 20):** Acesso a sistemas de vendas e internet.
3.  **TI (VLAN 30):** Gerenciamento de rede e servidores.
4.  **Convidados (VLAN 40):** Acesso isolado apenas para visitantes.

Cada departamento possui sua própria sub-rede IP e VLAN dedicada, todas conectadas a um roteador central que gerencia o tráfego entre elas (Roteamento Inter-VLAN).

## 🏗️ Topologia da Rede

![Topologia da Rede](topology.png)

A topologia consiste em:
*   **Roteador (Router Namespace):** Atua como o gateway padrão para todas as VLANs, utilizando sub-interfaces virtuais para cada VID (VLAN ID).
*   **Switch Virtual (Linux Bridge):** Simula um switch físico que transporta o tráfego de todas as VLANs.
*   **Hosts (Namespaces):** Simulam estações de trabalho em cada departamento, cada uma em sua respectiva VLAN.

## 🚀 Como Executar o Laboratório

### Pré-requisitos
- Sistema Linux (Ubuntu/Debian recomendado).
- Privilégios de superusuário (`sudo`).
- Utilitários de rede instalados (`iproute2`).

### Passo a Passo

1.  **Clone o repositório ou copie os arquivos para o seu servidor.**
2.  **Navegue até a pasta de scripts:**
    ```bash
    cd lab_vlan/scripts
    ```
3.  **Execute o script de configuração:**
    ```bash
    sudo ./setup_lab.sh
    ```
4.  **Teste a conectividade entre os hosts:**
    ```bash
    # Testar ping do Host Administrativo para o seu Gateway
    sudo ip netns exec admin_host ping 192.168.10.1

    # Testar ping do Host Administrativo para o Host de Vendas (Roteamento Inter-VLAN)
    sudo ip netns exec admin_host ping 192.168.20.10

    # Testar ping do Host TI para o Host de Convidados
    sudo ip netns exec ti_host ping 192.168.40.10
    ```
5.  **Limpe o laboratório após o uso:**
    ```bash
    sudo ./cleanup_lab.sh
    ```

## 📁 Estrutura do Projeto

```text
lab_vlan/
├── docs/               # Documentação teórica e técnica
│   ├── TEORIA.md       # Explicação sobre VLANs e 802.1Q
│   ├── CENARIO.md      # Detalhes do cenário empresarial simulado
│   └── TABELA_IP.md    # Tabela de endereçamento IP do laboratório
├── scripts/            # Scripts de automação do laboratório
│   ├── setup_lab.sh    # Script de criação do ambiente
│   └── cleanup_lab.sh  # Script de remoção do ambiente
├── topology.png        # Diagrama visual da rede
└── README.md           # Guia principal do projeto
```

## 📚 Documentação Adicional
Para uma compreensão mais profunda dos conceitos aplicados, consulte os arquivos na pasta `docs/`. Eles cobrem desde a teoria básica de VLANs até os detalhes específicos do endereçamento IP utilizado neste laboratório.
