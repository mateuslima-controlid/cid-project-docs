---
title: "Procedimento de Integração e Release"
doc-id: "P004"
doc-version: "01"
date: "24/06/2026"
author:
  - "[TODO: Nome do Autor]"
reviewed-by: "[TODO: Nome do Revisor]"
approved-by: "[TODO: Nome do Aprovador]"
status: "Rascunho"
product: "Engenharia de Produto — Control iD"
area: "Engenharia de Produto"
---

# Histórico de Revisões

| Versão | Data       | Autor     | Descrição da Alteração |
|--------|------------|-----------|------------------------|
| 01     | 24/06/2026 | [TODO]    | Versão inicial.        |

# Objetivo

Este procedimento define o ciclo de vida de uma tarefa de desenvolvimento — desde a abertura do ticket até o merge — e o processo completo de release: integração sequencial de PRs, testes automatizados em camadas, publicação de artefatos e validação pós-release.

O procedimento complementa o P002 (Desenvolvimento de Software) e recebe como entrada os resultados dos testes definidos no P003 (Testes, Verificação e Validação).

# Escopo

Aplica-se a todos os releases de software de produto (firmware, aplicações) e ao fluxo de integração de branches de desenvolvimento.

# Referências

| Documento | Título                                          | Relação                                                      |
|-----------|-------------------------------------------------|--------------------------------------------------------------|
| P001      | Procedimento de Controle de Projeto             | Procedimento raiz — ciclo de vida geral                      |
| P002      | Plano de Desenvolvimento de Software            | Complementa o fluxo de desenvolvimento e revisão de código   |
| P003      | Procedimento de Testes, Verificação e Validação | Define os testes executados nas fases de pré-release e validação |

# Ciclo de Vida de uma Tarefa

## Abertura de Ticket

Todo trabalho de desenvolvimento — nova funcionalidade, correção de bug ou melhoria — deve ter origem em um **ticket no Jira** antes de qualquer código ser escrito. O ticket deve conter:

- Descrição clara do que deve ser feito
- Critérios de aceitação
- Responsável (assignee)

## Nomenclatura de Branch

A branch é criada a partir do ticket Jira. O nome da branch é o identificador do ticket:

```
[PROJ-XXX]
```

Onde `PROJ` é o identificador do workspace Jira do projeto e `XXX` é o número sequencial do ticket.

**Exemplos:** `IDFW-423`, `IDAC-112`, `IDFMW-89`

> Não usar prefixos como `feature/` ou `fix/`. O identificador Jira é suficiente para rastreabilidade.

## Pull Request e Revisão

Um PR pode ser aberto a qualquer momento do desenvolvimento — inclusive antes de a task estar concluída, usando o modo **draft**. Um PR em draft sinaliza trabalho em andamento e não está elegível para aprovação ou merge.

Quando o desenvolvimento estiver concluído, o PR deve sair do modo draft. A partir daí:

1. Abrir (ou promover de draft) o Pull Request referenciando o ticket Jira na descrição.
2. Marcar os revisores designados.
3. O **líder técnico** define em qual release e em qual posição da fila este PR será mergeado.

Os revisores podem solicitar:

| Solicitação             | Descrição                                                                          |
|-------------------------|------------------------------------------------------------------------------------|
| Alterações de código    | Correções que o desenvolvedor deve aplicar antes da aprovação                     |
| Correção de comportamento | Implica novo ciclo de teste funcional pelo revisor                               |
| Rebase antecipado       | Quando a branch está muito defasada e pode gerar conflito na etapa de release      |

## Critérios de Aprovação do PR

O PR está pronto para merge quando atender **um** dos critérios abaixo:

| Critério                         | Condição                                                                                      |
|----------------------------------|-----------------------------------------------------------------------------------------------|
| Aprovação com teste funcional    | Ao menos **1 revisor** executou o teste funcional da feature/fix e aprovou                   |
| Aprovação por análise de código  | **Todos os revisores** aprovaram via análise de código (sem exigência de teste funcional)    |

> PRs aprovados apenas por análise de código dependem dos testes automatizados da pré-release para validação funcional.

# Política de Versionamento

## Formato

```
PROD.MAJOR.MINOR[-sufixo]
```

**Exemplos:** `8.5.2`, `8.6.0-rc1`, `8.5.2-beta`

O sufixo é **opcional** e indica versões de pré-release que não devem ser distribuídas em campo. Exemplos de sufixo: `-rc1`, `-beta`.

## Componentes da Versão

| Componente | Descrição                                                                                     | Quem define os critérios |
|------------|-----------------------------------------------------------------------------------------------|--------------------------|
| `PROD`     | Identificador numérico do projeto. **Nunca muda** após definido.                              | D001 do projeto          |
| `MAJOR`    | Incrementado conforme critério definido no D001 do projeto.                                   | D001 do projeto          |
| `MINOR`    | Incrementado conforme critério definido no D001 do projeto.                                   | D001 do projeto          |
| `[-sufixo]`| Opcional. Indica pré-release (`-rc1`, `-beta`). Sem sufixo = versão estável.                 | Líder técnico            |

> Os critérios específicos de incremento de `MAJOR` e `MINOR` são definidos no D001 de cada projeto, pois podem variar entre produtos. O `PROD` é atribuído uma única vez na criação do projeto e registrado no D001.

## Regras Adicionais

- Uma vez publicada, uma versão estável não pode ser alterada — correções geram um novo `MINOR`.
- Versões com sufixo não devem ser distribuídas em campo.
- A versão é registrada no código, no artefato de build e na tag Git (`git tag PROD.MAJOR.MINOR`).

# Processo de Release

## Fase 1 — Preparação dos Merges

O líder técnico inicia a preparação ao definir o escopo de uma release:

1. Selecionar os PRs aprovados que farão parte desta release.
2. Definir a versão conforme a política de versionamento (§4).
3. Criar a branch de release em **todos os repositórios envolvidos**:
   ```bash
   git checkout -b release/vX.Y.Z
   ```
4. Alterar o base branch dos PRs selecionados para `release/vX.Y.Z` (no GitHub/Bitbucket).

## Fase 2 — Integração Sequencial dos PRs

Os PRs são mergeados um a um, na ordem definida pelo líder técnico. Para cada PR:

```
┌─────────────────────────────────────────────┐
│  1. Rebase na release/vX.Y.Z                │  ← pular no primeiro PR
│     (se conflito → resolver com o dev)      │
│  2. Compilar                                │  ← deve passar sem erros
│  3. Mergear na release/vX.Y.Z               │
│  4. Próximo PR                              │
└─────────────────────────────────────────────┘
```

**Regras:**
- O primeiro PR não precisa de rebase — já parte da branch de release.
- A partir do segundo, fazer rebase antes de mergear para incorporar os commits anteriores.
- Se o rebase gerar conflito, o líder técnico pode juntar-se ao desenvolvedor original para resolver.
- O merge só ocorre após compilação bem-sucedida — a branch de release deve permanecer compilável a todo momento.

## Fase 3 — Testes e Pré-Release

### 3.1 — Testes Unitários

O **líder técnico** executa os testes unitários sobre a branch de release antes de gerar a pré-release:

- Todos os testes unitários devem passar.
- Falha bloqueia o avanço — investigar e corrigir na branch de release antes de continuar.

### 3.2 — Geração da Pré-Release

Com os testes unitários aprovados, uma **pré-release** é gerada a partir da branch `release/PROD.MAJOR.MINOR`.

### 3.3 — Smoke Test (Testes de Integração por Feature)

Todos os desenvolvedores cujos PRs foram mergeados nesta release são **convocados pelo líder técnico** para testar a pré-release. Cada desenvolvedor:

1. Executa os testes específicos de sua feature ou correção.
2. Executa os testes de integração relacionados à feature adicionada ou alterada.

O líder técnico pode adicionalmente solicitar a execução dos testes de integração gerais para verificar a sanidade geral do projeto.

Falhas encontradas no smoke test são decididas pelo líder técnico:
- **Corrigir antes do release** → nova integração (retorna à Fase 2 para o PR corretivo).
- **Aceitar como anomalia conhecida** → registrar no F001 e prosseguir com justificativa documentada.

### 3.4 — Testes de Verificação (Q/A)

O **líder técnico invoca o Q/A** para executar os testes de verificação após o smoke test aprovado:

| Escopo dos testes de verificação            | Quando                                                              |
|---------------------------------------------|---------------------------------------------------------------------|
| Requisitos relacionados às features da release | Padrão — toda release                                            |
| Suite completa de verificação               | Release `MAJOR`; ou sob demanda para acompanhar sanidade do projeto |

- Falha em verificação bloqueia o avanço para a publicação.
- Os testes de verificação podem ser disparados periodicamente, mesmo após uma release já publicada, como acompanhamento de sanidade do projeto.

## Fase 4 — Publicação do Release

Com todos os testes aprovados:

1. **Notas de release:** gerar nos idiomas definidos nas especificações do projeto (D001 ou D002).
2. **Artefatos:** publicar os binários e pacotes no servidor de distribuição.
3. **Release notes:** publicar junto com os artefatos.

## Fase 5 — Validação Pós-Release

Após a publicação, inicia-se a fase de Teste de Validação (P003). O tipo de validação é determinado com base no tipo de release, número de novas features e complexidade da mudança:

| Tipo               | Quando usar                                      | Descrição                                                                                                         |
|--------------------|--------------------------------------------------|-------------------------------------------------------------------------------------------------------------------|
| **Produto**        | Etapas iniciais do projeto ou release major      | Instala em clientes selecionados, valida o funcionamento geral do produto e acompanha a operação                  |
| **Monitoramento**  | Releases de atualização incremental              | Instala em produtos especificados e acompanha métricas; monitora remotamente à medida que clientes atualizam      |
| **Funcionalidade** | Correções ou features específicas                | Semelhante ao Produto, mas focado em validar uma correção ou funcionalidade particular em clientes específicos     |

O resultado da validação é registrado conforme P003 (seção Teste de Validação).

# Escalação de Requisitos

O líder técnico decide, na **Fase 1** da release, quais PRs e requisitos entram no escopo. Um PR pode ser **excluído** da release se:

- O PR não está aprovado.
- Há anomalia de severidade **Alta** em aberto relacionada à feature.
- O PR introduz risco de estabilidade para a release.

PRs excluídos permanecem abertos e são candidatos para a próxima release. A decisão deve ser registrada no ticket Jira correspondente.

# Responsabilidades

| Papel                        | Responsabilidade                                                                                    |
|------------------------------|-----------------------------------------------------------------------------------------------------|
| Desenvolvedor                | Criar branch no formato `[PROJ-XXX]`; desenvolver; abrir PR com descrição clara; resolver conflitos de rebase quando solicitado |
| Revisor                      | Executar análise de código ou teste funcional; solicitar alterações quando necessário; aprovar dentro do SLA definido no P002 |
| Líder Técnico                | Definir escopo e ordem de merge da release; criar branch de release; conduzir integração sequencial; decidir escalação de requisitos |
| [TODO: CI/DevOps]            | Manter pipeline de pré-release; gerar e publicar artefatos e release notes                          |
| [TODO: Eng. de Campo / Produto] | Conduzir validação pós-release conforme tipo definido (Produto, Monitoramento, Funcionalidade)   |
