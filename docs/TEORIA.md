# Entendendo as VLANs (Virtual Local Area Networks)

## O que são VLANs?

Uma **VLAN (Virtual Local Area Network)** é uma forma de segmentar uma rede física em múltiplas redes lógicas. Em vez de usar roteadores ou switches físicos separados para cada segmento de rede, as VLANs permitem que um único switch físico seja configurado para operar como múltiplos switches virtuais. Isso significa que dispositivos conectados ao mesmo switch físico, mas em VLANs diferentes, não podem se comunicar diretamente sem a intervenção de um roteador, como se estivessem em redes físicas distintas [1].

> "VLANs are logical groupings of network devices that appear to be on the same local area network (LAN) despite their geographical separation. They allow network administrators to segment networks based on functional, project, or application requirements, rather than on physical location." [Cisco Networking Academy]

## Por que usar VLANs?

O uso de VLANs oferece diversas vantagens em ambientes corporativos:

1.  **Segurança Aprimorada:** Isola o tráfego de diferentes departamentos ou tipos de dispositivos (e.g., funcionários, convidados, servidores), impedindo que um segmento acesse recursos de outro sem permissão explícita via roteamento.
2.  **Gerenciamento Simplificado:** Facilita a movimentação, adição e alteração de estações de trabalho, pois a configuração da VLAN é lógica e não depende da localização física da porta do switch.
3.  **Redução de Custos:** Diminui a necessidade de múltiplos switches físicos, otimizando o uso da infraestrutura existente.
4.  **Melhoria de Performance:** Reduz o tamanho dos domínios de broadcast, o que pode melhorar o desempenho da rede ao diminuir o tráfego desnecessário.
5.  **Flexibilidade:** Permite a criação de redes lógicas que abrangem múltiplos switches físicos, facilitando a organização de equipes distribuídas.

## Como as VLANs Funcionam?

As VLANs são implementadas principalmente através do padrão IEEE 802.1Q, que adiciona uma "tag" (etiqueta) aos quadros Ethernet. Essa tag contém um identificador de VLAN (VID), que permite ao switch identificar a qual VLAN o quadro pertence. Existem dois tipos principais de portas em um switch configurado com VLANs:

*   **Portas de Acesso (Access Ports):** Conectam dispositivos finais (computadores, impressoras) e pertencem a uma única VLAN. Os quadros que entram e saem dessas portas não são "taggeados" (untagged).
*   **Portas Tronco (Trunk Ports):** Conectam switches entre si ou switches a roteadores. Elas transportam o tráfego de múltiplas VLANs, e os quadros são "taggeados" com o VID para indicar a qual VLAN pertencem.

## Roteamento entre VLANs (Inter-VLAN Routing)

Para que dispositivos em VLANs diferentes possam se comunicar, é necessário um roteador ou um switch de Camada 3 (Layer 3 Switch). O roteador atua como um gateway para cada VLAN, encaminhando o tráfego entre elas. Isso pode ser feito de duas maneiras principais:

1.  **Router-on-a-Stick:** Um único roteador com uma única interface física configurada com sub-interfaces lógicas, cada uma atuando como gateway para uma VLAN diferente. O tráfego "taggeado" é enviado para o roteador através de uma porta tronco.
2.  **Switch de Camada 3:** O próprio switch possui capacidades de roteamento, permitindo que ele gerencie o roteamento entre as VLANs internamente, sem a necessidade de um roteador externo.

## Referências

[1] Cisco Networking Academy. "Introduction to Networks (ITN) Companion Guide." Cisco Press, 2016.
