---
title: "Rastreabilidade e Testes — [Projeto]"
doc-id: "[PROJ]-F001"
doc-version: "01"
date: "DD/MM/AAAA"
author:
  - "[Nome do Responsável]"
status: "Em Execução"
product: "[Nome do Produto]"
area: "Engenharia de Produto"
papersize: a3paper
fontsize: 9pt
geometry: "a3paper, landscape, top=15mm, bottom=15mm, left=18mm, right=18mm, headheight=18mm"
---

<!--
  TEMPLATE F001 — Rastreabilidade, Testes e Anomalias
  ─────────────────────────────────────────────────────
  Instruções:
  1. Copie para projects/[PROJ]/F001_[titulo].md
  2. Preencha o front matter YAML
  3. Adicione linhas nas tabelas conforme o projeto avança
  4. Status válidos: Pass | Fail | Pendente | Bloqueado | N/A
  5. Severidade válida: Alta | Média | Baixa
  6. Execute `make` para gerar o PDF
-->

# Histórico de Revisões

| Versão | Data       | Autor   | Descrição                |
|--------|------------|---------|--------------------------|
| 01     | DD/MM/AAAA | [Autor] | Versão inicial.          |

---

# RTM — Matriz de Rastreabilidade

> **Como usar:** para cada `REQ-NNN` criado no D001 (ou D002, se existir), adicione uma linha aqui. O campo **Status** é atualizado ao concluir o caso de teste correspondente.

| ID Req. | Categoria       | Descrição do Requisito                                                                 | ID Módulo / Componente | ID Caso de Teste | Método de Verificação   | Resultado Esperado                                               | Status   | Evidência / Observação  |
|---------|-----------------|----------------------------------------------------------------------------------------|------------------------|------------------|-------------------------|------------------------------------------------------------------|----------|-------------------------|
| REQ-001 | [Categoria]     | O sistema DEVE [comportamento].                                                        | [Módulo]               | TC-001           | [Método]                | [O que deve acontecer]                                           | Pendente |                         |
| REQ-002 |                 |                                                                                        |                        | TC-002           |                         |                                                                  | Pendente |                         |

**Status válidos:** `Pass` · `Fail` · `Pendente` · `Bloqueado` · `N/A`

---

# Log de Testes

> **Como usar:** crie o caso de teste (preencha até "Resultado Esperado") antes de executar. Preencha "Resultado Obtido" e "Pass/Fail" durante a execução. Salve evidências em `assets/` e referencie na coluna "Observação".

## TC-001 — [Título do Caso de Teste]

| Campo               | Valor                                                |
|---------------------|------------------------------------------------------|
| **ID**              | TC-001                                               |
| **ID Req.**         | REQ-001                                              |
| **Data Execução**   | DD/MM/AAAA                                           |
| **Testador**        | [Nome]                                               |
| **Pass / Fail**     | Pendente                                             |

**Pré-condição / Setup:**
[Descreva o estado inicial necessário: versão de firmware, hardware específico, configuração prévia.]

**Passos:**

1. [Passo 1]
2. [Passo 2]
3. [Passo 3]

**Resultado Esperado:**
[O que o sistema deve fazer ou exibir.]

**Resultado Obtido:**
[Preencher durante a execução.]

**Evidência:** [ex: `assets/ANX-001.png`]

---

## TC-002 — [Título do Caso de Teste]

| Campo               | Valor                                                |
|---------------------|------------------------------------------------------|
| **ID**              | TC-002                                               |
| **ID Req.**         | REQ-002                                              |
| **Data Execução**   | DD/MM/AAAA                                           |
| **Testador**        | [Nome]                                               |
| **Pass / Fail**     | Pendente                                             |

**Pré-condição / Setup:**
[Setup necessário.]

**Passos:**

1. [Passo 1]
2. [Passo 2]

**Resultado Esperado:**
[Esperado.]

**Resultado Obtido:**
[Preencher durante a execução.]

**Evidência:** —

---

# Anomalias

> **Como usar:** abra uma anomalia para qualquer divergência entre resultado esperado e obtido. Preencha a causa raiz e ação corretiva assim que identificadas. Anomalias de severidade **Alta** bloqueiam o encerramento do projeto.

## ANO-001 — [Título da Anomalia]

| Campo               | Valor                                                |
|---------------------|------------------------------------------------------|
| **ID**              | ANO-001                                              |
| **Data**            | DD/MM/AAAA                                           |
| **Encontrada por**  | [Nome]                                               |
| **ID Teste Origem** | TC-001                                               |
| **ID Req. Afetado** | REQ-001                                              |
| **Severidade**      | Alta                                                 |
| **Status**          | Aberta                                               |

**Descrição:**
[Descreva o comportamento incorreto observado, com detalhes suficientes para reproduzir.]

**Causa Raiz:**
[Preencher após análise.]

**Ação Corretiva:**
[Descrever a correção aplicada ou planejada.]

**Evidência:** [ex: `assets/ANX-002.png`]

---

# Resumo

> Atualizar manualmente ao final de cada ciclo de testes.

## Requisitos

| Métrica             | Valor |
|---------------------|-------|
| Total de requisitos |       |
| Pass                |       |
| Fail                |       |
| Pendente            |       |
| Cobertura (%)       |       |

## Testes

| Métrica             | Valor |
|---------------------|-------|
| Total de testes     |       |
| Pass                |       |
| Fail                |       |
| Pendente            |       |
| Taxa de sucesso (%) |       |

## Anomalias

| Métrica             | Valor |
|---------------------|-------|
| Total de anomalias  |       |
| Abertas             |       |
| Em Análise          |       |
| Resolvidas          |       |
| Alta severidade     |       |

## Status Geral do Projeto

| Critério de Encerramento                             | Status    |
|------------------------------------------------------|-----------|
| Todos os requisitos com Pass ou N/A                  | Pendente  |
| Sem anomalias abertas de severidade Alta             | Pendente  |
| D004 (relatório de encerramento) aprovado            | Pendente  |
