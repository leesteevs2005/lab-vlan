# Cenário Empresarial: Implementação de VLANs em uma Pequena Empresa

## Introdução

Este laboratório simula a implementação de VLANs em uma pequena empresa com diferentes departamentos e requisitos de segurança e comunicação. O objetivo é segmentar a rede para melhorar a segurança, o desempenho e a capacidade de gerenciamento, utilizando um único switch físico e um roteador para roteamento inter-VLAN.

## Estrutura da Empresa

A empresa possui os seguintes departamentos e requisitos:

*   **Departamento Administrativo:** Responsável por finanças e recursos humanos. Requer alta segurança e acesso restrito a servidores específicos.
*   **Departamento de Vendas:** Equipe de vendas que precisa de acesso à internet e a um sistema CRM.
*   **Departamento de TI:** Responsável pela infraestrutura de rede e servidores. Requer acesso a todas as VLANs para gerenciamento.
*   **Rede de Convidados:** Uma rede separada para visitantes, com acesso apenas à internet e completamente isolada da rede corporativa.

## Requisitos de Rede

Para atender às necessidades da empresa, a rede será segmentada da seguinte forma:

| Departamento         | VLAN ID | Sub-rede IP      | Gateway        | Descrição                                                              |
| :------------------- | :------ | :--------------- | :------------- | :--------------------------------------------------------------------- |
| **Administrativo**   | 10      | `192.168.10.0/24`  | `192.168.10.1` | Acesso a sistemas internos e restritos.                                |
| **Vendas**           | 20      | `192.168.20.0/24`  | `192.168.20.1` | Acesso a CRM e internet.                                               |
| **TI**               | 30      | `192.168.30.0/24`  | `192.168.30.1` | Acesso de gerenciamento a todas as VLANs e servidores.                 |
| **Convidados**       | 40      | `192.168.40.0/24`  | `192.168.40.1` | Acesso isolado à internet.                                             |
| **Rede de Gerenciamento** | 99      | `192.168.99.0/24`  | `192.168.99.1` | Rede para gerenciamento do switch e roteador (não simulada diretamente com namespaces, mas importante para o conceito). |

## Desafios e Soluções

*   **Desafio:** Como permitir que os departamentos Administrativo e Vendas se comuniquem com servidores específicos na VLAN de TI, mas não entre si diretamente?
    *   **Solução:** Implementar roteamento inter-VLAN no roteador central e configurar regras de firewall (ACLs) para controlar o tráfego entre as VLANs. (Neste laboratório, focaremos no roteamento inter-VLAN básico).
*   **Desafio:** Como garantir que a rede de Convidados esteja completamente isolada da rede corporativa?
    *   **Solução:** A VLAN de Convidados terá seu próprio gateway e não terá rotas para as outras VLANs corporativas, apenas para a internet.
*   **Desafio:** Como otimizar o uso de hardware de rede?
    *   **Solução:** Utilizar um único switch físico (simulado por bridges Linux) com portas configuradas para diferentes VLANs e um único roteador (simulado por um namespace Linux) com interfaces virtuais para cada VLAN.

## Simulação com Linux Network Namespaces

Neste laboratório, utilizaremos **Linux Network Namespaces** para criar ambientes de rede isolados que simulam hosts e roteadores. Interfaces virtuais (veth pairs) e bridges Linux serão usadas para conectar esses namespaces e simular o comportamento de switches e roteadores com suporte a VLANs (802.1Q).
