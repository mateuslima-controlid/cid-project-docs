---
title: "Especificação de Requisitos — Indoor Video Station"
doc-id: "IVS-D002"
doc-version: "01"
date: "30/07/2026"
author:
  - "Mateus Mangueira"
reviewed-by: "[Nome do Revisor]"
approved-by: "[Nome do Aprovador]"
status: "Rascunho"
product: "Indoor Video Station (IVS)"
area: "Engenharia de Produto"
---

# Histórico de Revisões

| Versão | Data       | Autor            | Descrição da Alteração                        |
|--------|------------|------------------|
| 01     | 30/07/2026 | Mateus Mangueira | Versão inicial — levantamento de requisitos.  |

# Identificação do Projeto

| Campo              | Valor                                    |
|--------------------|
| Código do Projeto  | `IVS-2026`                               |
| Produto / Sistema  | Indoor Video Station (IVS)               |
| Versão de Software | 1.0.0                                    |
| Responsável        | Mateus Mangueira                         |
| Data de Abertura   | 30/07/2026                               |

# Objetivo

Este documento especifica os requisitos funcionais e não funcionais do software embarcado do Indoor Video Station (IVS). O IVS é um terminal Android com display touchscreen de 7" destinado a videochamadas integradas com doorbells, câmeras RTSP e dispositivos da infraestrutura ControlID, com reconhecimento facial local via NPU embarcada.

Este documento complementa o `IVS-D001`, detalhando os requisitos de alto nível definidos naquele documento em grupos funcionais e requisitos verificáveis individualmente.

# Contexto e Descrição do Sistema

O IVS atua como estação central de comunicação e controle de acesso em ambientes residenciais e comerciais. O sistema recebe e realiza chamadas de vídeo de/para dispositivos registrados, monitora câmeras locais, controla acessos via SecBox ControlID e realiza reconhecimento facial local sem dependência de serviços externos.

## Diagrama de Contexto

> Inserir diagrama de contexto após definição de arquitetura (IVS-D003).

| Anexo   | Descrição                          | Localização          |
|---------|------------------------------------|
| ANX-001 | Diagrama de contexto do sistema    | `assets/ANX-001.png` |

## Principais Interfaces

| Interface        | Tipo     | Descrição                                                                 |
|------------------|----------|---------------------------------------------------------------------------|
| Display 7"       | Hardware | Interface de interação principal com o usuário.                           |
| Câmera RGB       | Hardware | Câmera frontal para captura de imagens e vídeo do usuário local e reconhecimento de face.          |
| Câmera IR       | Hardware | Câmera frontal IR para auxiliar no reconhecimento facial e liveness.          |
| Microfone/Alto-falante | Hardware | Entrada e saída de áudio para chamadas.                              |
| Wi-Fi / Ethernet | Hardware | Conectividade de rede local para comunicação com dispositivos.            |
| Porta RS485 | Hardware  | Conexão com a secbox para controle de acesso para portas, sensores, botões e Wiegand. Pode ser usado para conexão OSDP.           |
| Dispositivos RTSP | Externo | Doorbells, câmeras e outros dispositivos de vídeo na rede local.          |
| USB              | Hardware | Porta para exportação e importação de dados via pendrive.                 |

# Suposições e Restrições

## Suposições

- O IVS e os dispositivos registrados estão na mesma rede local (LAN).
- A SecBox ControlID pode ser usada para controle de acesso diretamente pelo IVS.
- A plataforma Android do IVS possui NPU com API acessível para inferência de reconhecimento facial. 
- O algoritmo de reconhecimento facial é de terceiros e serão fornecidos como biblioteca integrada ao projeto.
- O algoritmo de liveness é interno ControlID e aproveitado da linha de controle de acesso. 
- Dispositivos de terceiros (câmeras, doorbells) suportam protocolo RTSP padrão.

## Restrições

| Tipo            | Restrição                                                                                   |
|-----------------|---------------------------------------------------------------------------------------------|
| Hardware        | Display 7" touchscreen. Conectividade: Wi-Fi + Ethernet. USB disponível.                   |
| Plataforma      | Android embarcado — versão a definir no D003.                                               |
| Armazenamento   | Capacidade de flash a definir com base no hardware selecionado.                             |
| Algoritmos      | Reconhecimento facial dependente da stack proprietária com suporte à NPU do hardware.       |
| Rede            | Operação restrita à rede local (LAN). Sem requisito de nuvem ou acesso remoto externo.     |

---

# Sumário de Grupos de Requisitos

| ID Grupo | Nome do Grupo                  | Descrição resumida                                                        | Qtd. Req. |
|----------|--------------------------------|---------------------------------------------------------------------------|-----------|
| REQ-1.1  | Conectividade                  | Conexão de rede via Wi-Fi e Ethernet                                      | 4         |
| REQ-1.2  | Chamadas de Vídeo e Áudio      | Realização, recepção e modos alternativos de comunicação                  | 6         |
| REQ-1.3  | Gerenciamento de Dispositivos  | Cadastro, remoção, monitoramento de status                                | 5         |
| REQ-1.4  | Controle de Acesso (SecBox)    | Integração com SecBox para portas, sensores, botões e Wiegand             | 5         |
| REQ-1.5  | Reconhecimento Facial          | Detecção local via NPU e servidor para dispositivos conectados            | 4         |
| REQ-1.6  | Gravação e Captura             | Gravação de chamadas e captura de câmeras                                 | 4         |
| REQ-1.7  | Histórico de Eventos           | Registro de chamadas, acessos e detecções com imagens associadas          | 6         |
| REQ-1.8  | Gerenciamento de Usuários      | Cadastro, biometria, exportação e importação                              | 5         |
| REQ-1.9  | Interface e Sistema            | Tela touchscreen, tela de descanso e configuração                         | 4         |

---

# Requisitos Funcionais

> Use **DEVE** para obrigatório, **PODE** para recomendado.

## REQ-1.1 — Conectividade

> Requisitos de conectividade de rede do IVS. O equipamento DEVE estar acessível na rede local para comunicação com dispositivos, SecBox e servidor de reconhecimento.

| ID        | Descrição                                                                                         | Prioridade |
|-----------|---------------------------------------------------------------------------------------------------|------------|
| REQ-1.1.1 | O sistema DEVE suportar conexão de rede via interface Ethernet.                                   | Alta       |
| REQ-1.1.2 | O sistema DEVE suportar conexão de rede via Wi-Fi (2.4 GHz e 5 GHz).                             | Alta       |
| REQ-1.1.3 | O sistema DEVE operar normalmente com apenas uma das interfaces ativas (Ethernet ou Wi-Fi).       | Alta       |
| REQ-1.1.4 | O sistema DEVE exibir o status da conexão de rede ativa na interface do usuário.                  | Média      |

## REQ-1.2 — Chamadas de Vídeo e Áudio

> Comunicação bidirecional de vídeo e áudio entre o IVS e dispositivos registrados (doorbells, outros IVS, etc.). Inclui modos de monitoramento sem chamada formal.

| ID        | Descrição                                                                                              | Prioridade |
|-----------|--------------------------------------------------------------------------------------------------------|------------|
| REQ-1.2.1 | O sistema DEVE permitir iniciar uma chamada de vídeo e áudio para um dispositivo registrado.           | Alta       |
| REQ-1.2.2 | O sistema DEVE permitir receber e atender chamadas originárias de dispositivos registrados.            | Alta       |
| REQ-1.2.3 | O sistema DEVE permitir encerrar uma chamada em andamento.                                             | Alta       |
| REQ-1.2.4 | O sistema DEVE permitir acessar a câmera de um dispositivo sem estabelecer chamada (modo monitor).     | Alta       |
| REQ-1.2.5 | O sistema DEVE permitir acionar o áudio de um dispositivo sem estabelecer chamada (modo intercomunicação). | Alta  |
| REQ-1.2.6 | O sistema DEVE exibir notificação visual e sonora para chamadas recebidas.                             | Alta       |

## REQ-1.3 — Gerenciamento de Dispositivos

> Funcionalidades para cadastrar, configurar e monitorar dispositivos compatíveis na rede local.

| ID        | Descrição                                                                                              | Prioridade |
|-----------|--------------------------------------------------------------------------------------------------------|------------|
| REQ-1.3.1 | O sistema DEVE permitir cadastrar dispositivos compatíveis (doorbell, câmera RTSP, dispositivos ControlID). | Alta  |
| REQ-1.3.2 | O sistema DEVE permitir remover dispositivos cadastrados.                                              | Alta       |
| REQ-1.3.3 | O sistema DEVE exibir o status de cada dispositivo cadastrado (online, offline, ocupado).              | Alta       |
| REQ-1.3.4 | O sistema DEVE permitir atribuir nome e configurações individuais a cada dispositivo cadastrado.       | Média      |
| REQ-1.3.5 | O sistema DEVE suportar múltiplos dispositivos cadastrados e ativos simultaneamente.                   | Alta       |

## REQ-1.4 — Controle de Acesso (SecBox)

> Integração com a SecBox ControlID para leitura de entradas e acionamento de saídas de controle de acesso.

| ID        | Descrição                                                                                              | Prioridade |
|-----------|--------------------------------------------------------------------------------------------------------|------------|
| REQ-1.4.1 | O sistema DEVE integrar com a SecBox ControlID através da conexão RS485.                 | Alta       |
| REQ-1.4.2 | O sistema DEVE permitir acionar portas conectadas à SecBox.                                            | Alta       |
| REQ-1.4.3 | O sistema DEVE ler o estado de sensores conectados à SecBox (ex.: sensor de porta aberta/fechada).     | Alta       |
| REQ-1.4.4 | O sistema DEVE ler o estado de botões conectados à SecBox.                                             | Alta       |
| REQ-1.4.5 | O sistema DEVE suportar comunicação Wiegand (entrada e saída) via SecBox.                              | Alta       |

## REQ-1.5 — Reconhecimento Facial

> Identificação biométrica local e como serviço para dispositivos conectados.

| ID        | Descrição                                                                                              | Prioridade |
|-----------|--------------------------------------------------------------------------------------------------------|------------|
| REQ-1.5.1 | O sistema DEVE realizar reconhecimento facial localmente utilizando a NPU embarcada.                   | Alta       |
| REQ-1.5.2 | O sistema DEVE reconhecer automaticamente usuários cadastrados a partir da câmera frontal do IVS.      | Alta       |
| REQ-1.5.3 | O sistema DEVE operar como servidor de reconhecimento facial para dispositivos conectados.             | Alta       |
| REQ-1.5.4 | O sistema DEVE capturar e armazenar a imagem do rosto de pessoas não reconhecidas no histórico.        | Alta       |

## REQ-1.6 — Gravação e Captura

> Registro de chamadas e captura de imagens de dispositivos.

| ID        | Descrição                                                                                              | Prioridade |
|-----------|--------------------------------------------------------------------------------------------------------|------------|
| REQ-1.6.1 | O sistema DEVE permitir gravar o áudio e vídeo de chamadas realizadas ou recebidas.                   | Média      |
| REQ-1.6.2 | O sistema DEVE permitir capturar imagens estáticas da câmera de um dispositivo registrado.            | Média      |
| REQ-1.6.3 | O sistema DEVE armazenar gravações e capturas em armazenamento local.                                  | Média      |
| REQ-1.6.4 | O sistema DEVE permitir exportar gravações e capturas via pendrive USB.                                | Média      |

## REQ-1.7 — Histórico de Eventos

> Rastreabilidade de todos os eventos relevantes do sistema.

| ID        | Descrição                                                                                              | Prioridade |
|-----------|--------------------------------------------------------------------------------------------------------|------------|
| REQ-1.7.1 | O sistema DEVE registrar eventos de chamadas (iniciadas, recebidas, não atendidas) com data, hora e dispositivo. | Alta |
| REQ-1.7.2 | O sistema DEVE registrar eventos de acionamento de acesso (porta, sensor, botão) com data, hora e origem. | Alta |
| REQ-1.7.3 | O sistema DEVE registrar eventos de reconhecimento facial com data, hora e resultado (identificado/desconhecido). | Alta |
| REQ-1.7.4 | O sistema DEVE salvar a imagem do rosto capturado junto ao evento de detecção facial.                  | Alta       |
| REQ-1.7.5 | O sistema DEVE permitir cadastrar um novo usuário a partir de uma imagem de rosto registrada no histórico. | Alta  |
| REQ-1.7.6 | O sistema DEVE permitir exportar o histórico de eventos via pendrive USB.                              | Média      |

## REQ-1.8 — Gerenciamento de Usuários

> Ciclo de vida completo dos usuários no sistema, incluindo biometria e portabilidade de dados.

| ID        | Descrição                                                                                              | Prioridade |
|-----------|--------------------------------------------------------------------------------------------------------|------------|
| REQ-1.8.1 | O sistema DEVE permitir cadastrar usuários com nome e biometria facial.                                | Alta       |
| REQ-1.8.2 | O sistema DEVE permitir remover usuários cadastrados.                                                  | Alta       |
| REQ-1.8.3 | O sistema DEVE permitir editar os dados de um usuário cadastrado.                                      | Alta       |
| REQ-1.8.4 | O sistema DEVE permitir exportar a base de usuários via pendrive USB.                                  | Alta       |
| REQ-1.8.5 | O sistema DEVE permitir importar uma base de usuários via pendrive USB.                                | Alta       |

## REQ-1.9 — Interface e Sistema

> Requisitos de interface do usuário e comportamento geral do sistema.

| ID        | Descrição                                                                                              | Prioridade |
|-----------|--------------------------------------------------------------------------------------------------------|------------|
| REQ-1.9.1 | O sistema DEVE operar em tela touchscreen de 7 polegadas como interface principal de interação.        | Alta       |
| REQ-1.9.2 | O sistema DEVE exibir uma tela de descanso configurável quando inativo, com suporte a vídeo personalizado. | Alta  |
| REQ-1.9.3 | O sistema DEVE fornecer interface de configuração para parâmetros do sistema (rede, dispositivos, usuários). | Alta |
| REQ-1.9.4 | O sistema PODE suportar múltiplos idiomas, com português brasileiro como padrão.                      | Baixa      |

---

# Requisitos Não Funcionais

| ID      | Atributo         | Descrição                                                                                                  | Prioridade |
|---------|------------------|------------------------------------------------------------------------------------------------------------|------------|
| RNF-001 | Desempenho       | O reconhecimento facial local DEVE produzir resultado em ≤ 1 segundo por frame em condições normais de uso. | Alta      |
| RNF-002 | Desempenho       | A chamada DEVE ser estabelecida em ≤ 5 segundos após o comando do usuário em condições normais de rede.   | Alta       |
| RNF-003 | Disponibilidade  | O sistema DEVE operar continuamente por pelo menos 30 dias sem reinicialização não planejada.              | Alta       |
| RNF-004 | Segurança        | A comunicação entre o IVS e a SecBox DEVE ser através do protocolo já definido na linha de Acesso.                                                 | Alta       |
| RNF-005 | Armazenamento    | O sistema DEVE manter histórico de pelo menos 30 dias de operação típica sem necessidade de limpeza manual. | Média     |

---

# Critérios de Aceitação

| ID Req.   | Critério de Aceitação                                                                               | Método de Verificação              |
|-----------|-----------------------------------------------------------------------------------------------------|------------------------------------|
| REQ-1.1.1 | IVS conectado via Ethernet opera normalmente: chamada estabelecida, stream RTSP exibido.            | Teste funcional                    |
| REQ-1.1.2 | IVS conectado via Wi-Fi opera normalmente: chamada estabelecida, stream RTSP exibido.               | Teste funcional                    |
| REQ-1.1.3 | IVS desconectado de Ethernet opera normalmente via Wi-Fi (e vice-versa).                            | Teste de conectividade             |
| REQ-1.2.1 | Chamada iniciada pelo IVS é recebida pelo dispositivo alvo em ≤ 3 s.                                | Teste funcional                    |
| REQ-1.2.2 | Chamada do dispositivo é recebida e atendida pelo IVS. Vídeo e áudio funcionais.                   | Teste funcional                    |
| REQ-1.2.4 | Câmera do dispositivo acessível no IVS sem chamada em ≤ 3 s.                                       | Teste funcional                    |
| REQ-1.3.3 | Status de dispositivos online/offline reflete o estado real em ≤ 10 s após mudança.                | Teste funcional                    |
| REQ-1.4.2 | Porta acionada pelo IVS abre em ≤ 1 s do comando, com SecBox respondendo.                          | Teste funcional com SecBox         |
| REQ-1.5.1 | Usuário cadastrado reconhecido corretamente em ≥ 95% das tentativas (banco de 50 usuários, lab).   | Teste de verificação — lab         |
| REQ-1.5.3 | Dispositivo conectado recebe resultado de reconhecimento via servidor IVS em ≤ 2 s.               | Teste de integração                |
| REQ-1.7.4 | 100% dos eventos de detecção facial têm imagem associada no histórico.                             | Inspeção de log                    |
| REQ-1.8.4 | Base de usuários exportada via USB e reimportada sem perda ou corrupção de dados.                   | Teste funcional                    |
| RNF-001   | Tempo de resposta do reconhecimento facial ≤ 1 s medido em 20 amostras consecutivas.              | Teste de desempenho                |
| RNF-002   | Tempo de estabelecimento de chamada ≤ 3 s em 95% das tentativas em rede local.                    | Teste de desempenho                |

# Dependências e Interfaces com Outros Documentos

| Documento  | Relação                                                                              |
|------------|--------------------------------------------------------------------------------------|
| IVS-D001   | Especificação de Projeto — cada REQ-1.X.Y rastreado a um REQ-NNN do D001            |
| IVS-D003   | Arquitetura — descreverá como cada grupo de requisitos é realizado em módulos        |
| IVS-F001   | Rastreabilidade — mapeia cada REQ-1.X.Y e RNF-NNN para casos de teste TC-NNN        |

# Glossário

| Termo        | Definição                                                                                     |
|--------------|-----------------------------------------------------------------------------------------------|
| IVS          | Indoor Video Station — equipamento Android com display 7" e câmera frontal.                   |
| SecBox       | Controlador de acesso ControlID com entradas/saídas digitais e suporte a Wiegand.             |
| RTSP         | Real Time Streaming Protocol — protocolo padrão para streaming de vídeo em rede local.        |
| NPU          | Neural Processing Unit — processador dedicado a inferência de redes neurais no hardware IVS.  |
| Wiegand      | Protocolo de comunicação de 1 via utilizado em controle de acesso para leitoras de cartão.    |
| Modo monitor | Acesso à câmera de um dispositivo sem estabelecer chamada bidirecional formal.                 |
| Modo intercomunicação | Acesso ao canal de áudio de um dispositivo sem estabelecer chamada formal.            |

# Observações e Pendências

- **Codec de vídeo/áudio:** protocolo e codec para chamadas a definir na arquitetura (D003). Pode impactar latência e compatibilidade com dispositivos de terceiros.
- **Número máximo de dispositivos:** limite de dispositivos cadastrados e streams simultâneos a definir com base em testes de desempenho da plataforma.
- **Protocolo IVS ↔ dispositivos ControlID:** a definir — se existe protocolo proprietário ou se usa RTSP+SIP como base.
- **Servidor de reconhecimento facial (REQ-1.5.3):** API e protocolo de comunicação entre o servidor IVS e os clientes (dispositivos) a definir no D003.
- **Capacidade de armazenamento:** impacta REQ-1.6.3 (gravações) e RNF-005 (histórico 30 dias). A definir com especificação de hardware.
- **Critério RNF-001 (reconhecimento facial ≥ 95%):** deve ser revisado após integração inicial com a stack de algoritmos proprietários.

# Anexos

| ID Anexo | Descrição                         | Localização          |
|----------|-----------------------------------|----------------------|
| ANX-001  | Diagrama de contexto do sistema   | `assets/ANX-001.png` |
