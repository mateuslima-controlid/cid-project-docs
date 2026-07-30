---
title: "[Título — Especificação de Requisitos de Software]"
doc-id: "[PROJ]-D002"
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
  TEMPLATE D002 — Especificação de Requisitos de Software (SRS)
  ──────────────────────────────────────────────────────────────
  Instruções:
  1. Copie este arquivo para projects/[PROJ]/D002_[titulo].md
  2. Preencha o front matter YAML acima
  3. Substitua todos os campos entre [colchetes]
  4. Use este documento para projetos com requisitos mais complexos
     que exijam documento dedicado, separado da análise técnica (D001).

  Esquema de IDs:
  ┌────────────────────────────────────────────────────────────────┐
  │  REQ-1.X     → grupo de requisitos funcionais                  │
  │                ex: REQ-1.1 — Cadastro de Usuários              │
  │  REQ-1.X.Y   → requisito específico dentro do grupo            │
  │                ex: REQ-1.1.1 — O sistema DEVE ...              │
  │  RNF-NNN     → requisito não funcional (numeração plana)       │
  └────────────────────────────────────────────────────────────────┘

  Cada REQ-X.Y.Z deve aparecer em uma linha da RTM do F001.
  Remova este bloco de comentário antes de publicar.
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

[Descrever o propósito deste documento: qual software ou funcionalidade está sendo especificada e qual o contexto. Indicar se este documento complementa ou substitui a seção de Requisitos do D001.]

# Contexto e Descrição do Sistema

[Descrever o sistema ou funcionalidade de forma geral: o que ele faz, quem o usa, como se insere no produto maior.]

## Diagrama de Contexto

> Incluir ou referenciar diagrama que mostra o sistema e suas interfaces externas.

| Anexo   | Descrição                       | Localização          |
|---------|---------------------------------|----------------------|
| ANX-001 | Diagrama de contexto do sistema | `assets/ANX-001.png` |

## Principais Interfaces

| Interface      | Tipo                       | Descrição                            |
|----------------|----------------------------|--------------------------------------|
| [Interface 1]  | Hardware / Software / Usuário | [O que entra/sai por esta interface] |
| [Interface 2]  |                            |                                      |

# Suposições e Restrições

## Suposições

> Premissas assumidas ao escrever estes requisitos. Se uma suposição se mostrar falsa, os requisitos afetados devem ser revisados.

- [Ex.: O firmware target é o V8 rodando em hardware iDFace 3.5"]
- [Ex.: Protocolo de comunicação entre módulos é I2C com endereço fixo 0x38]

## Restrições

| Tipo            | Restrição                                                             |
|-----------------|-----------------------------------------------------------------------|
| Hardware        | [Ex.: Flash disponível: 512 KB. RAM disponível: 64 KB]               |
| Regulatória     | [Ex.: Deve operar de -10°C a 60°C conforme norma XYZ]                |
| Prazo           | [Ex.: Release v8.6.0 até DD/MM/AAAA]                                  |
| Compatibilidade | [Ex.: Backward compatible com protocolo de comunicação v2.x]         |

---

# Sumário de Grupos de Requisitos

> Índice dos grupos de requisitos funcionais. Cada grupo é detalhado na seção seguinte.

| ID Grupo | Nome do Grupo               | Descrição resumida                                        | Qtd. Req. |
|----------|-----------------------------|-----------------------------------------------------------|-----------|
| REQ-1.1  | [Nome do Grupo 1]           | [Escopo funcional deste grupo em uma linha]               |           |
| REQ-1.2  | [Nome do Grupo 2]           | [Escopo funcional deste grupo em uma linha]               |           |
| REQ-1.3  | [Nome do Grupo 3]           | [Escopo funcional deste grupo em uma linha]               |           |

---

# Requisitos Funcionais

> Use **DEVE** para obrigatório, **PODE** para recomendado.
> Cada `REQ-X.Y.Z` deve ser único, verificável e rastreável. Copiar cada ID para a RTM do F001.

## REQ-1.1 — [Nome do Grupo 1]

> [Descrição do escopo funcional coberto por este grupo. Ex.: requisitos relacionados ao cadastro e gerenciamento de usuários no sistema.]

| ID        | Descrição                                                        | Prioridade | Fonte / Origem       |
|-----------|------------------------------------------------------------------|------------|----------------------|
| REQ-1.1.1 | O sistema DEVE [comportamento esperado mensurável].             | Alta       | [Jira / Stakeholder] |
| REQ-1.1.2 | O sistema DEVE [comportamento esperado mensurável].             | Alta       |                      |
| REQ-1.1.3 | O sistema PODE [comportamento recomendado].                     | Média      |                      |

## REQ-1.2 — [Nome do Grupo 2]

> [Descrição do escopo funcional coberto por este grupo.]

| ID        | Descrição                                                        | Prioridade | Fonte / Origem       |
|-----------|------------------------------------------------------------------|------------|----------------------|
| REQ-1.2.1 | O sistema DEVE [comportamento esperado mensurável].             | Alta       |                      |
| REQ-1.2.2 | O sistema DEVE [comportamento esperado mensurável].             | Alta       |                      |

## REQ-1.3 — [Nome do Grupo 3]

> [Descrição do escopo funcional coberto por este grupo.]

| ID        | Descrição                                                        | Prioridade | Fonte / Origem       |
|-----------|------------------------------------------------------------------|------------|----------------------|
| REQ-1.3.1 | O sistema DEVE [comportamento esperado mensurável].             | Alta       |                      |
| REQ-1.3.2 | O sistema PODE [comportamento recomendado].                     | Baixa      |                      |

---

# Requisitos Não Funcionais

> Requisitos de qualidade que se aplicam ao sistema como um todo, não a uma funcionalidade específica.
> Numeração plana: `RNF-NNN`.

| ID      | Atributo         | Descrição                                                                         | Prioridade |
|---------|------------------|-----------------------------------------------------------------------------------|------------|
| RNF-001 | Desempenho       | O sistema DEVE responder a [ação] em menos de [N] ms em [condições].             | Alta       |
| RNF-002 | Confiabilidade   | O sistema DEVE operar continuamente por [N] horas sem reinicialização inesperada. | Alta       |
| RNF-003 | Manutenibilidade | Logs de diagnóstico DEVEM ser acessíveis via [interface] para suporte.            | Média      |
| RNF-004 | Segurança        | [Ex.: Comunicação entre módulos DEVE ser validada com checksum CRC-16.]           | Média      |

---

# Critérios de Aceitação

> Critérios mensuráveis que definem quando cada requisito foi atendido. Usados como base para os casos de teste no F001.

| ID Req.   | Critério de Aceitação                                                | Método de Verificação              |
|-----------|----------------------------------------------------------------------|------------------------------------|
| REQ-1.1.1 | [Critério mensurável — ex.: operação concluída em 100% dos casos]   | [Teste funcional / inspeção]       |
| REQ-1.1.2 |                                                                      |                                    |
| REQ-1.2.1 |                                                                      |                                    |
| RNF-001   | [Ex.: latência ≤ N ms em 95% das amostras]                          | [Teste de desempenho automatizado] |

# Dependências e Interfaces com Outros Documentos

| Documento   | Relação                                                                       |
|-------------|-------------------------------------------------------------------------------|
| [PROJ]-D001 | Análise técnica — referencia os REQ-X.Y.Z deste D002                         |
| [PROJ]-D003 | Arquitetura — descreve como os requisitos são realizados em módulos           |
| [PROJ]-F001 | Rastreabilidade — mapeia REQ-X.Y.Z para casos de teste TC-NNN                |

# Glossário

| Termo     | Definição                                |
|-----------|------------------------------------------|
| [Termo 1] | [Definição clara e não ambígua]          |

# Observações e Pendências

- [Itens pendentes de definição, alinhamentos com stakeholders, dependências externas]

# Anexos

| ID Anexo | Descrição                           | Localização          |
|----------|-------------------------------------|----------------------|
| ANX-001  | [Diagrama de contexto ou outro doc] | `assets/ANX-001.png` |
