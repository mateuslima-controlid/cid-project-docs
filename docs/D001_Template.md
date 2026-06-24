---
title: "[Título do Documento]"
doc-id: "[PROJ]-D001"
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
  TEMPLATE D001 — Especificação / Investigação
  ─────────────────────────────────────────────
  Instruções:
  1. Copie este arquivo para projects/[PROJ]/D001_[titulo].md
  2. Preencha o front matter YAML acima
  3. Substitua todos os campos entre [colchetes]
  4. Remova este bloco de comentário
  5. Execute `make` para gerar o PDF
-->

# Histórico de Revisões

| Versão | Data       | Autor     | Descrição da Alteração |
|--------|------------|-----------|------------------------|
| 01     | DD/MM/AAAA | [Autor]   | Versão inicial.        |

# Objetivo

[Descreva de forma objetiva o propósito deste documento: o que está sendo investigado ou especificado e qual o escopo de aplicação. 1 a 3 parágrafos.]

# Considerações e Contexto

- [Contexto técnico relevante — versões de HW/FW, componentes envolvidos]
- [Histórico de ocorrências que motivaram este documento]
- [Limitações do escopo da investigação ou especificação]

# Amostras / Escopo

> Liste as unidades, versões ou componentes considerados. Mantenha rastreabilidade com número de série ou lote sempre que possível.

| ID | Descrição          | Versão HW / FW | Lote / Data | Observação          |
|----|--------------------|----------------|-------------|---------------------|
| A1 | [Descrição]        | [VX.X / X.X.X] | [AAAA]      | [CTP Atual/Antigo]  |
| A2 |                    |                |             |                     |

# Requisitos

> Cada requisito deve ser único, verificável e rastreável. Use **SHALL** para obrigatório, **SHOULD** para recomendado. O `REQ-NNN` deve ser copiado para a RTM no F001.

| ID      | Categoria      | Descrição                                       | Prioridade | Fonte     |
|---------|----------------|-------------------------------------------------|------------|-----------|
| REQ-001 | [Categoria]    | O sistema SHALL [comportamento esperado].        | Alta       | [Fonte]   |
| REQ-002 |                |                                                 |            |           |

**Categorias:** Funcional · Interface · Desempenho · Compatibilidade · Diagnóstico  
**Prioridades:** Alta · Média · Baixa

# Análise / Especificação

> Use uma subseção por categoria de falha ou funcionalidade especificada.

## [Categoria ou Item 1]

[Descreva o comportamento observado, a causa identificada e/ou o comportamento esperado.]

- **Evidência:** [dado coletado, log, foto — referencie o Anexo ANX-NNN]
- **Causa raiz:** [causa identificada]
- **Encaminhamento:** [solução proposta ou ação]

## [Categoria ou Item 2]

[Repita o padrão acima para cada item.]

# Critérios de Aceitação

> Os critérios devem ser objetivos e mensuráveis. O ID do Requisito deve coincidir com a Seção "Requisitos".

| ID Req. | Critério de Aceitação                         | Método de Verificação                        |
|---------|-----------------------------------------------|----------------------------------------------|
| REQ-001 | [Critério mensurável]                         | [Teste funcional / inspeção / revisão]       |
| REQ-002 |                                               |                                              |

# Distribuição de Resultados / Sumário

| Amostra | QTD / Lote | Chip / Versão  | Defeito / Categoria | Status      |
|---------|------------|----------------|---------------------|-------------|
| A1      | [N / XXXX] | [CTP / VX.X.X] | [F1 / F2 / F3]      | Investigado |

# Observações

- [Observação relevante 1]
- [Pendências ou pontos em acompanhamento]
- [Itens a monitorar após a correção]

# Anexos

| ID Anexo | Descrição                        | Localização                          |
|----------|----------------------------------|--------------------------------------|
| ANX-001  | [Descrição da evidência]         | `assets/ANX-001.png`                 |
| ANX-002  |                                  |                                      |
