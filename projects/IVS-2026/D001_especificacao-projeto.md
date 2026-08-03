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
| Versão de Software   | 1.0.0 (primeira release)                          |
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

# Objetivo

O Indoor Video Station (IVS) é um equipamento com Android embarcado destinado a realizar videochamadas integradas com dispositivos de acesso e monitoramento — doorbells, câmeras RTSP e dispositivos da infraestrutura ControlID. O equipamento opera como terminal de comunicação, controle de acesso e ponto de reconhecimento facial local, consolidando em uma única plataforma funcionalidades que hoje exigem múltiplos dispositivos.

Este projeto especifica o software embarcado da primeira versão do IVS, cobrindo o ciclo completo desde o levantamento de requisitos até a publicação da release 1.0.0.

# Escopo

**Dentro do escopo:**

- Aplicação Android embarcada para operação no IVS (display 7", Wi-Fi, Ethernet).
- Integração com dispositivos via RTSP local e protocolo ControlID.
- Integração com SecBox ControlID para controle de portas, sensores, botões e Wiegand.
- Interface de usuário para chamadas, gerenciamento de dispositivos e configuração.
- Motor de reconhecimento facial local via NPU embarcada (algoritmos proprietários).
- Servidor de reconhecimento facial para dispositivos conectados.
- Gerenciamento de usuários e exportação de dados por pendrive USB.
- Hardware do IVS (PCB, mecânica, alimentação, seleção de componentes).

**Fora do escopo:**

- Desenvolvimento dos algoritmos de reconhecimento facial (uso de stack proprietária existente).
- Aplicativo mobile para controle remoto do IVS.
- Integração com protocolos SIP/VoIP externos ou plataformas de terceiros.
- Backend em nuvem ou sincronização remota de dados.

# Contexto e Justificativa

O mercado de controle de acesso e monitoramento residencial e comercial demanda soluções integradas que combinem videochamada, reconhecimento facial e controle de acesso em um único dispositivo. O IVS nasce para preencher essa lacuna no portfólio ControlID, complementando a linha de doorbells e controladores com uma estação de comunicação e gestão local.

- O IVS utiliza plataforma Android com NPU dedicada, permitindo inferência local de reconhecimento facial sem dependência de nuvem.
- A integração com a SecBox ControlID reutiliza a infraestrutura já instalada em clientes existentes.
- A arquitetura de software e a metodologia de implementação **ainda não estão definidas** e serão especificadas no D003 após alinhamento com a equipe.

# Requisitos

> Os requisitos detalhados — IDs, descrições, critérios de aceitação e rastreabilidade — estão especificados em `IVS-D002`. Esta seção apresenta apenas o resumo das categorias.

| Grupo   | Categoria                     | Descrição resumida                                                          |
|---------|-------------------------------|-----------------------------------------------------------------------------|
| REQ-1.1 | Conectividade                 | Conexão de rede via Wi-Fi e Ethernet                                        |
| REQ-1.2 | Chamadas de Vídeo e Áudio     | Realização, recepção e modos alternativos de comunicação                    |
| REQ-1.3 | Gerenciamento de Dispositivos | Cadastro, remoção e monitoramento de status de dispositivos                 |
| REQ-1.4 | Controle de Acesso (SecBox)   | Integração com SecBox para portas, sensores, botões e Wiegand               |
| REQ-1.5 | Reconhecimento Facial         | Detecção local via NPU e servidor de reconhecimento para dispositivos       |
| REQ-1.6 | Gravação e Captura            | Gravação de chamadas e captura de câmeras de dispositivos                   |
| REQ-1.7 | Histórico de Eventos          | Registro de chamadas, acessos e detecções faciais com imagens associadas    |
| REQ-1.8 | Gerenciamento de Usuários     | Cadastro, biometria, exportação e importação de usuários                    |
| REQ-1.9 | Interface e Sistema           | Tela touchscreen 7", tela de descanso e configuração do sistema             |
| RNF     | Não Funcionais                | Desempenho, disponibilidade, segurança e armazenamento                      |

# Documentos do Projeto

| Código      | Título                                                | Status      | Localização                                            |
|-------------|-------------------------------------------------------|-------------|--------------------------------------------------------|
| `IVS-D001`  | Especificação de Projeto — Indoor Video Station       | Rascunho    | `projects/IVS-2026/D001_especificacao-projeto.md`      |
| `IVS-D002`  | Especificação de Requisitos                           | Rascunho    | `projects/IVS-2026/D002_especificacao-requisitos.md`   |
| `IVS-D003`  | Descrição da Arquitetura de Software                  | —           | `projects/IVS-2026/D003_arquitetura.md`                |
| `IVS-D004`  | Relatório de Encerramento                             | —           | `projects/IVS-2026/D004_encerramento.md`               |
| `IVS-F001`  | Rastreabilidade e Testes                              | Em Execução | `projects/IVS-2026/F001_rtm-testes.md`                 |

# Observações e Pendências

- **Arquitetura não definida:** tecnologias de comunicação, codec de vídeo/áudio, protocolo IVS↔dispositivos, e framework de aplicação Android ainda não estão definidos. O D003 será criado após alinhamento de arquitetura.
- **Metodologia de implementação não definida:** abordagem de desenvolvimento (modular, camadas, etc.) será formalizada no D003 e no P002 do projeto.
- **Algoritmos de reconhecimento facial:** dependem da disponibilidade da stack proprietária com suporte à NPU do hardware selecionado. Os critérios de REQ-1.5 (D002) devem ser revisados após integração inicial.
- **Capacidade de armazenamento local:** precisa ser definida com base no hardware (flash disponível), impactando os grupos de gravação (REQ-1.6) e histórico (REQ-1.7) especificados no D002.
- **Número de dispositivos simultâneos:** limite máximo de dispositivos cadastrados e streams simultâneos a ser definido na arquitetura.
- **Aprovação de revisores e aprovadores:** preencher campos `reviewed-by` e `approved-by` antes da publicação oficial.
