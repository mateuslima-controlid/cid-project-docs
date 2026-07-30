---
title: "[Título — Descrição da Arquitetura de Software]"
doc-id: "[PROJ]-D003"
doc-version: "01"
date: "DD/MM/AAAA"
author:
  - "[Nome do Autor]"
reviewed-by: "[Nome do Revisor]"
approved-by: "[Nome do Aprovador]"
status: "Rascunho"
product: "[Nome do Produto / Linha]"
area: "Engenharia de Produto"
---

<!--
  TEMPLATE D003 — Descrição da Arquitetura de Software (SAD)
  ───────────────────────────────────────────────────────────
  Instruções:
  1. Copie este arquivo para projects/[PROJ]/D003_[titulo].md
  2. Preencha o front matter YAML acima
  3. Substitua todos os campos entre [colchetes]
  4. Referencie diagramas salvos em assets/ como ANX-NNN
  5. Remova este bloco de comentário antes de publicar
  6. Execute `make` para gerar o PDF

  Relação com outros documentos:
  - D002: requisitos — os módulos aqui descritos realizam os REQ-NNN do D002
  - D001: investigação/análise técnica — pode referenciar decisões arquiteturais
  - F001: rastreabilidade — módulos identificados aqui podem ser usados como "ID Módulo" na RTM
-->

# Histórico de Revisões

| Versão | Data       | Autor     | Descrição da Alteração |
|--------|------------|-----------|------------------------|
| 01     | DD/MM/AAAA | [Autor]   | Versão inicial.        |

# Identificação do Projeto

| Campo                  | Valor                              |
|------------------------|------------------------------------|
| Código do Projeto      | [PROJ] — ex.: `iDFace-SW-2026`     |
| Produto / Sistema      | [Nome do produto ou sistema]       |
| Versão de Software     | [Versão alvo — ex.: v8.6.0]        |
| Responsável            | [Nome do responsável técnico]      |
| Data de Abertura       | DD/MM/AAAA                         |

# Objetivo

[Descrever o propósito deste documento: qual sistema de software está sendo descrito, em qual versão e qual o nível de detalhamento pretendido. 2 a 3 parágrafos.]

[Indicar as principais decisões arquiteturais capturadas e quais stakeholders são os leitores-alvo deste documento — ex.: equipe de desenvolvimento, revisores técnicos, integradores.]

# Escopo Arquitetural

[Descrever o que está dentro e fora do escopo deste documento. Ex.: "Este documento descreve a arquitetura do firmware do iDFace a partir do HAL até a camada de aplicação. O driver de baixo nível do CTP está fora do escopo — referenciado como componente externo."]

# Visão Geral da Arquitetura

[Descrever em 3 a 5 parágrafos o estilo arquitetural adotado e as principais decisões de design. Ex.: arquitetura em camadas, event-driven, RTOS-based, monolítica, cliente-servidor, etc.]

**Estilo arquitetural:** [Ex.: Camadas (HAL → Drivers → Middleware → Application) sobre FreeRTOS]

**Principais características:**
- [Característica 1 — ex.: comunicação entre módulos via filas de mensagem RTOS]
- [Característica 2 — ex.: ausência de estado compartilhado global entre módulos]
- [TODO: completar]

## Diagrama de Visão Geral

> Incluir diagrama de blocos de alto nível do sistema.

| Anexo   | Descrição                               | Localização               |
|---------|-----------------------------------------|---------------------------|
| ANX-001 | Diagrama de visão geral da arquitetura  | `assets/ANX-001.png`      |

# Contexto do Sistema

[Descrever como o software se insere no sistema maior: hardware, sistemas externos, usuários. Um diagrama de contexto C4 (nível 1) é adequado aqui.]

## Atores e Sistemas Externos

| Ator / Sistema Externo | Tipo          | Interação com o software                              |
|------------------------|---------------|-------------------------------------------------------|
| [Ex.: Usuário/Admin]   | Humano        | [Ex.: configura via interface web ou display local]   |
| [Ex.: Servidor LDAP]   | Sistema       | [Ex.: autenticação de usuários]                      |
| [Ex.: CTP FT6336G]     | Hardware      | [Ex.: envia eventos de toque via I2C]                 |
| [TODO: completar]      |               |                                                       |

## Diagrama de Contexto

| Anexo   | Descrição                     | Localização               |
|---------|-------------------------------|---------------------------|
| ANX-002 | Diagrama de contexto (C4-L1)  | `assets/ANX-002.png`      |

# Módulos e Submódulos

> Esta seção descreve a decomposição do sistema em módulos. Cada módulo corresponde a uma unidade de software com responsabilidade bem definida. Os IDs de módulo aqui definidos devem ser usados como "ID Módulo / Componente" na RTM do F001.

## Visão de Módulos

| ID Módulo | Nome do Módulo          | Responsabilidade principal                                      | Requisitos realizados         |
|-----------|-------------------------|-----------------------------------------------------------------|-------------------------------|
| MOD-01    | [Nome]                  | [O que este módulo faz — uma frase]                             | REQ-001, REQ-002              |
| MOD-02    | [Nome]                  |                                                                 |                               |
| MOD-03    | [Nome]                  |                                                                 |                               |
| [TODO]    |                         |                                                                 |                               |

## MOD-01 — [Nome do Módulo]

**Responsabilidade:** [Descrever de forma objetiva o que este módulo faz e o que está fora do seu escopo.]

**Submódulos:**

| ID Submódulo | Nome                  | Responsabilidade                                     |
|--------------|-----------------------|------------------------------------------------------|
| MOD-01.1     | [Nome]                | [Responsabilidade específica]                        |
| MOD-01.2     | [Nome]                |                                                      |

**Interfaces:**

| Interface    | Direção   | Tipo           | Descrição                                          |
|--------------|-----------|----------------|----------------------------------------------------|
| [Nome]       | Entrada   | [I2C / UART / Função / Fila RTOS / etc.] | [O que chega e de onde]      |
| [Nome]       | Saída     | [Tipo]         | [O que sai e para onde]                            |

**Dependências:** [Listar outros módulos dos quais MOD-01 depende — ex.: MOD-02, MOD-03]

**Diagrama:**

| Anexo   | Descrição              | Localização               |
|---------|------------------------|---------------------------|
| ANX-003 | Diagrama do MOD-01     | `assets/ANX-003.png`      |

---

## MOD-02 — [Nome do Módulo]

**Responsabilidade:** [TODO]

**Submódulos:**

| ID Submódulo | Nome   | Responsabilidade |
|--------------|--------|------------------|
| MOD-02.1     | [Nome] |                  |

**Interfaces:**

| Interface | Direção | Tipo | Descrição |
|-----------|---------|------|-----------|
| [TODO]    |         |      |           |

**Dependências:** [TODO]

---

> _Repetir a estrutura acima para cada módulo adicional._

# Componentes Unitários

> Componentes unitários são as unidades de implementação de menor granularidade — funções, tasks RTOS, drivers, classes. Esta seção é opcional para projetos menores; use apenas quando a rastreabilidade em nível de componente for necessária.

| ID Componente | Módulo pai | Nome / Símbolo          | Tipo              | Responsabilidade                               |
|---------------|------------|-------------------------|-------------------|------------------------------------------------|
| COMP-01       | MOD-01     | `ctp_init()`            | Função C          | Inicializa o controlador CTP via I2C           |
| COMP-02       | MOD-01     | `ctp_read_event()`      | Função C          | Lê evento de toque da fila de interrupção      |
| COMP-03       | MOD-02     | `task_display_update`   | Task FreeRTOS     | Atualiza o display com base nos eventos de UI  |
| [TODO]        |            |                         |                   |                                                |

# Interfaces e Comunicação Entre Módulos

[Descrever como os módulos se comunicam: quais protocolos, quais estruturas de dados, quais mecanismos de sincronização (filas, semáforos, callbacks).]

## Diagrama de Comunicação

| Anexo   | Descrição                          | Localização               |
|---------|------------------------------------|---------------------------|
| ANX-004 | Diagrama de comunicação / sequência | `assets/ANX-004.png`     |

## Tabela de Interfaces Inter-Módulo

| Origem   | Destino  | Mecanismo        | Dados trocados                        | Frequência / Trigger             |
|----------|----------|------------------|---------------------------------------|----------------------------------|
| MOD-01   | MOD-02   | [Fila RTOS]      | `struct ctp_event_t`                  | A cada evento de toque           |
| MOD-02   | MOD-03   | [Callback]       | `uint8_t display_cmd[]`               | A cada ciclo de refresh          |
| [TODO]   |          |                  |                                       |                                  |

# Decisões Arquiteturais (ADRs)

> Registrar aqui as decisões de design significativas: o contexto, as alternativas consideradas e a justificativa da escolha. Isso é especialmente valioso para onboarding e revisões futuras.

## ADR-001 — [Título da Decisão]

| Campo         | Valor                                                             |
|---------------|-------------------------------------------------------------------|
| **Data**      | DD/MM/AAAA                                                        |
| **Status**    | Aceita / Em Análise / Substituída por ADR-NNN                     |
| **Contexto**  | [Qual problema ou restrição motivou esta decisão?]                |
| **Decisão**   | [O que foi decidido?]                                             |
| **Alternativas descartadas** | [O que mais foi considerado e por quê foi descartado?] |
| **Consequências** | [Quais as implicações positivas e negativas desta decisão?]   |

---

## ADR-002 — [Título da Decisão]

| Campo         | Valor    |
|---------------|----------|
| **Data**      | DD/MM/AAAA |
| **Status**    | [TODO]   |
| **Contexto**  | [TODO]   |
| **Decisão**   | [TODO]   |
| **Alternativas descartadas** | [TODO] |
| **Consequências** | [TODO] |

# Rastreabilidade: Requisitos → Módulos

> Esta tabela mapeia os requisitos do D002 para os módulos que os realizam.

| ID Req. | Descrição resumida                    | Módulo(s) responsável(is) | Componente(s) chave         |
|---------|---------------------------------------|---------------------------|-----------------------------|
| REQ-001 | [TODO]                                | MOD-01                    | COMP-01, COMP-02             |
| REQ-002 | [TODO]                                | MOD-01, MOD-02            |                              |
| [TODO]  |                                       |                           |                              |

# Riscos Arquiteturais

| ID    | Risco                                                          | Probabilidade | Impacto | Mitigação                                   |
|-------|----------------------------------------------------------------|---------------|---------|---------------------------------------------|
| R-001 | [Ex.: Latência de I2C superior ao esperado em carga máxima]   | Média         | Alta    | [Ex.: Usar DMA; medir com osciloscópio]     |
| R-002 | [TODO]                                                         |               |         |                                             |

# Observações e Pendências

- [TODO: listar decisões arquiteturais ainda em aberto, diagramas a criar, revisões necessárias]

# Anexos

| ID Anexo | Descrição                               | Localização               |
|----------|-----------------------------------------|---------------------------|
| ANX-001  | Diagrama de visão geral da arquitetura  | `assets/ANX-001.png`      |
| ANX-002  | Diagrama de contexto (C4-L1)            | `assets/ANX-002.png`      |
| ANX-003  | Diagrama do MOD-01                      | `assets/ANX-003.png`      |
| ANX-004  | Diagrama de comunicação / sequência     | `assets/ANX-004.png`      |
