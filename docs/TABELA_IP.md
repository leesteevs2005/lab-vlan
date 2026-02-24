# Tabela de Endereçamento IP do Laboratório

A tabela abaixo detalha o endereçamento IP utilizado na simulação do laboratório de VLANs.

| Dispositivo / Interface | VLAN ID | Endereço IP      | Máscara de Rede | Gateway Padrão | Descrição                                      |
| :---------------------- | :------ | :--------------- | :-------------- | :------------- | :--------------------------------------------- |
| **Router (Sub-int 10)** | 10      | `192.168.10.1`     | `255.255.255.0`   | N/A            | Gateway para a VLAN Administrativa.            |
| **Router (Sub-int 20)** | 20      | `192.168.20.1`     | `255.255.255.0`   | N/A            | Gateway para a VLAN de Vendas.                 |
| **Router (Sub-int 30)** | 30      | `192.168.30.1`     | `255.255.255.0`   | N/A            | Gateway para a VLAN de TI.                     |
| **Router (Sub-int 40)** | 40      | `192.168.40.1`     | `255.255.255.0`   | N/A            | Gateway para a VLAN de Convidados.             |
| **Host Administrativo** | 10      | `192.168.10.10`    | `255.255.255.0`   | `192.168.10.1`   | Estação de trabalho do depto. Administrativo.  |
| **Host Vendas**         | 20      | `192.168.20.10`    | `255.255.255.0`   | `192.168.20.1`   | Estação de trabalho do depto. de Vendas.       |
| **Host TI**             | 30      | `192.168.30.10`    | `255.255.255.0`   | `192.168.30.1`   | Estação de trabalho do depto. de TI.           |
| **Host Convidados**     | 40      | `192.168.40.10`    | `255.255.255.0`   | `192.168.40.1`   | Dispositivo de visitante na rede de Convidados. |

## Notas de Configuração

*   **VLAN Tagging:** O roteador utiliza o padrão IEEE 802.1Q para identificar o tráfego de cada VLAN através de sub-interfaces virtuais (e.g., `eth0.10`).
*   **Roteamento Inter-VLAN:** O roteamento entre as sub-redes é realizado pelo namespace `router`, que possui o encaminhamento IP (`ip_forward`) habilitado.
*   **Isolamento:** Embora o roteamento básico esteja configurado, em um cenário real, seriam aplicadas regras de firewall (iptables/nftables) para restringir o tráfego entre as VLANs conforme as políticas da empresa.
