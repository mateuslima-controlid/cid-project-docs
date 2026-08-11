---
title: "Especificação de Projeto — Indoor Video Station"
doc-id: "IVS-D001"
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

| Versão | Data       | Autor            | Descrição da Alteração              |
|--------|------------|------------------|-------------------------------------|
| 01     | 30/07/2026 | Mateus Mangueira | Versão inicial — levantamento de requisitos de alto nível. |

# Identificação do Projeto

| Campo                | Valor                                             |
|----------------------|---------------------------------------------------|
| Código do Projeto    | `IVS-2026`                                        |
| Produto / Linha      | Indoor Video Station (IVS)                        |
| Nome do Produto      | iDHome(TODO: ????)                                |
| Versão de Software   | 0.0.1 (primeira release)                          |
| Responsável          | Mateus Mangueira                                  |
| Data de Abertura     | 30/07/2026                                        |
| Data de Encerramento | — (preencher ao encerrar)                         |

# Política de Versionamento

> Esta seção define a política de versionamento específica deste projeto.

## Identificador do Produto (PROD)

| Campo | Valor |
|-------|-------|
| PROD  | `1`   |

O `PROD` identifica o Indoor Video Station no esquema de versionamento e **nunca é alterado** após definido.

## Formato da Versão

```
1.MAJOR.MINOR[-sufixo]
```

O sufixo é **opcional**, utilizado apenas em pré-releases.

## Sufixos de Pré-Release

| Sufixo         | Significado       | Critério de uso                                                        |
|----------------|-------------------|------------------------------------------------------------------------|
| `-rc1`, `-rc2` | Release Candidate | Candidata a release após testes de integração e verificação aprovados. |
| `-beta`        | Beta              | Versão para testes em campo controlado antes do release geral.         |

Versões com sufixo não devem ser distribuídas como release oficial.

## Critérios de Incremento

### MAJOR

Incrementar `MAJOR` quando:

- Mudança de protocolo de comunicação com dispositivos incompatível com versões anteriores.
- Mudança de versão de plataforma Android que exija reformulação da aplicação.
- Reformulação significativa de arquitetura que altere comportamentos estabelecidos.

### MINOR

Incrementar `MINOR` quando:

- Nova funcionalidade adicionada.
- Correção de bug em produção.
- Melhoria de desempenho ou estabilidade sem quebra de compatibilidade.

## Versionamento de hardware

Versionamento independente do de software (não usa o `PROD` nem o formato `1.MAJOR.MINOR`),
específico para a placa do IVS.

### Formato

```
Rev X.Y
```

- `X` — versão da placa.
- `Y` — incrementa com pequenos ajustes na placa.

### Critérios de Incremento

#### X

Incrementar `X` quando:

- Sai da fase de desenvolvimento para produção (`0` → `1`).
- A partir de `1`, para alterações mais intensas: mudança de processador, re-layout ou
  redimensionamento da placa.

#### Y

Incrementar `Y` quando:

- Pequenos ajustes na placa que não se encaixam nos critérios de incremento de `X`.

# Objetivo

O Indoor Video Station (IVS) é um equipamento com Android embarcado destinado a realizar videochamadas integradas com dispositivos de acesso e monitoramento — doorbells, câmeras RTSP e dispositivos da infraestrutura ControlID. O equipamento opera como terminal de comunicação, controle de acesso e monitoramento, consolidando em uma única plataforma funcionalidades que hoje exigem múltiplos dispositivos.

Este projeto especifica o produto da primeira versão do IVS, cobrindo o ciclo completo desde o levantamento de requisitos até a publicação da release 1.0.0.

# Contexto e Justificativa

O mercado de controle de acesso e monitoramento residencial e comercial demanda soluções integradas que combinem videochamada e controle de acesso em um único dispositivo. O IVS nasce para preencher essa lacuna no portfólio ControlID, complementando a linha de doorbells e controladores com uma estação de comunicação e gestão local.

- O IVS utiliza plataforma Android, sendo uma tecnologia moderna e padrão do mercado.
- A integração com o MAE ControlID reutiliza a infraestrutura já instalada em clientes existentes.

## Casos de Uso

> Cenários básicos de operação do IVS — cobertura inicial proposta para revisão; a lista será expandida.

### Atendimento de campainha (doorbell)

Um visitante aciona a campainha de um iDBell ControlID cadastrado. O IVS recebe a chamada de vídeo, exibe a notificação na tela e toca o alerta sonoro. O morador atende pela tela do IVS, visualiza o vídeo e conversa em áudio bidirecional com o visitante, e decide liberar o acesso (aciona o MAE) ou encerrar a chamada sem liberar.

### Monitoramento de câmeras

O usuário acessa a tela de câmeras do IVS e visualiza, em tempo real, o stream RTSP de uma ou mais câmeras cadastradas (em grade ou tela cheia), sem necessidade de atender uma chamada.

### Liberação remota via aplicativo mobile

O morador está fora de casa e recebe, no aplicativo mobile, a notificação de uma chamada de doorbell originada no IVS. Ele atende remotamente, visualiza o vídeo, conversa com o visitante e libera o acesso via MAE, sem precisar estar próximo ao IVS.

### Evento de segurança (sensor/alarme)

Um sensor de porta, janela ou botão de pânico integrado ao MAE dispara um evento. O IVS exibe um alerta visual/sonoro na tela, independentemente da tela atual (inclusive na tela de descanso), e registra o evento no histórico.

### Intercomunicação entre ambientes

O usuário realiza uma chamada de vídeo/áudio de um IVS para outro IVS/interfone cadastrado na mesma instalação (ex.: quarto → portaria), usando o servidor de interfonia local, sem depender de conectividade externa.

### Cadastro e gerenciamento de dispositivos

O instalador ou administrador acessa a tela de gerenciamento de dispositivos do IVS e cadastra um novo doorbell, câmera RTSP, controlador de acesso ControlID ou dispositivo MAE, informando os dados de conexão necessários; o IVS passa a monitorar o status (online/offline) do dispositivo cadastrado.

### Exportação de histórico

O usuário insere um pendrive USB no IVS e exporta o histórico de chamadas, acessos e gravações associadas, para consulta ou backup externo.

### Tela de descanso

Sem interação por um período configurável, o IVS exibe a tela de descanso (relógio/hora); qualquer toque na tela ou evento relevante (chamada, alarme) retorna o equipamento ao estado normal.

**TODO**: adicionar mocks de tela e arquitetura de dispositivos para os cenários acima.

# Escopo

**Dentro do escopo:**

- Aplicação Android embarcada para operação no IVS.
- Integração com dispositivos via RTSP local.
- Servidor de interfonia para chamadas bidirecionais locais.
- Integração com MAE ControlID.
- Interface de gerenciamento de chamadas, gerenciamento de dispositivos e configuração.
- Exportação de dados por pendrive USB.
- Hardware do IVS (PCB, mecânica, alimentação, seleção de componentes).
- Aplicativo mobile para controle remoto do IVS.

**Fora do escopo:**

- Integração com protocolos SIP/VoIP externos ou plataformas de terceiros.


**Duvidas e pendências:**

- Backend em nuvem ou sincronização remota de dados.
- Armazenamento de videos/audio em cartão de memória

# Requisitos

> Os requisitos detalhados — IDs, descrições, critérios de aceitação e rastreabilidade — estão especificados em `IVS-D002`. Esta seção apresenta apenas o resumo das categorias.

| Grupo   | Categoria                     | Descrição resumida                                                          |
|---------|-------------------------------|-------------------------------------------------------------------------------|
| REQ-1.1 | Conectividade                 | Conexão de rede via Wi-Fi e Ethernet (Bluetooth?)                            |
| REQ-1.2 | Chamadas de Vídeo e Áudio     | Realização, recepção e modos alternativos de comunicação                    |
| REQ-1.3 | Gerenciamento de Dispositivos | Cadastro, remoção e monitoramento de status de dispositivos                 |
| REQ-1.4 | Controle de Acesso (MAE)      | Integração com MAE para portas, sensores, botões e Wiegand                  |
| REQ-1.5 | Gravação e Captura            | Gravação de chamadas e captura de câmeras de dispositivos                   |
| REQ-1.6 | Histórico de Eventos          | Registro de chamadas e acessos                                              |
| REQ-1.7 | Gerenciamento de Usuários     | Cadastro, exportação e importação de usuários                               |
| REQ-1.8 | Interface e Sistema           | Tela touchscreen 7", tela de descanso e configuração do sistema             |
| RNF     | Não Funcionais                | Desempenho, disponibilidade, segurança e armazenamento                      |

# Documentos do Projeto

| Código      | Título                                                | Status      | Localização                                            |
|-------------|-------------------------------------------------------|-------------|--------------------------------------------------------|
| `IVS-D001`  | Especificação de Projeto — Indoor Video Station       | Rascunho    | `projects/IVS-2026/D001_especificacao-projeto.md`      |
| `IVS-D002`  | Especificação de Requisitos                           | Rascunho    | `projects/IVS-2026/D002_especificacao-requisitos.md`   |
| `IVS-D003`  | Descrição da Arquitetura de Software                  | —           | `projects/IVS-2026/D003_arquitetura.md`                |
| `IVS-D004`  | Relatório de Encerramento                             | —           | `projects/IVS-2026/D004_encerramento.md`               |
| `IVS-F001`  | Rastreabilidade e Testes                              | Em Execução | `projects/IVS-2026/F001_rtm-testes.md`                 |

# Glossário

| Termo                  | Definição                                                                                      |
|------------------------|--------------------------------------------------------------------------------------------------|
| IVS                    | Indoor Video Station — equipamento Android com display 7" destinado a videochamadas integradas. |
| MAE                    | Módulo de Acesso Externo — controlador de acesso ControlID com entradas/saídas digitais e suporte a Wiegand, conectado via RS485. |
| RTSP                   | Real Time Streaming Protocol — protocolo padrão para streaming de vídeo em rede local.          |
| Wiegand                | Protocolo de comunicação de 1 via utilizado em controle de acesso para leitoras de cartão.       |
| Doorbell / iDBell      | Dispositivo de campainha com câmera, integrado ao IVS via RTSP para videochamada de recepção.    |
| Modo monitor           | Acesso à câmera de um dispositivo sem estabelecer chamada bidirecional formal.                   |
| Modo intercomunicação  | Acesso ao canal de áudio de um dispositivo sem estabelecer chamada formal.                       |

# Observações e Pendências

- **Arquitetura não definida:** tecnologias de comunicação, codec de vídeo/áudio, protocolo IVS↔dispositivos, e framework de aplicação Android ainda não estão definidos. O D003 será criado após alinhamento de arquitetura.
- **Metodologia de implementação não definida:** abordagem de desenvolvimento (modular, camadas, etc.) será formalizada no D003 e no P002 do projeto.
- **Capacidade de armazenamento local:** precisa ser definida com base no hardware (flash disponível), impactando os grupos de gravação (REQ-1.5) e histórico (REQ-1.6) especificados no D002.
- **Número de dispositivos simultâneos:** limite máximo de dispositivos cadastrados e streams simultâneos a ser definido na arquitetura.
- **Aprovação de revisores e aprovadores:** preencher campos `reviewed-by` e `approved-by` antes da publicação oficial.
