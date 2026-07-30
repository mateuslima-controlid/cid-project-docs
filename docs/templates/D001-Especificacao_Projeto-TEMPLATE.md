---
title: "Especificação de Projeto — [Nome do Projeto]"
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
  TEMPLATE D001 — Especificação de Projeto
  ─────────────────────────────────────────
  Instruções:
  1. Copie este arquivo para projects/[PROJ]/D001_especificacao-projeto.md
  2. Preencha o front matter YAML acima (o título sempre começa com
     "Especificação de Projeto — " seguido do nome do projeto)
  3. Substitua todos os campos entre [colchetes]
  4. A seção "Documentos do Projeto" funciona como índice central —
     atualize-a conforme novos documentos forem criados
  5. Remova este bloco de comentário antes de publicar
  6. Execute `make` para gerar o PDF
-->

# Histórico de Revisões

| Versão | Data       | Autor     | Descrição da Alteração       |
|--------|------------|-----------|------------------------------|
| 01     | DD/MM/AAAA | [Autor]   | Versão inicial.              |

# Identificação do Projeto

| Campo               | Valor                                                              |
|---------------------|--------------------------------------------------------------------|
| Código do Projeto   | [PROJ] — ex.: `iDFace-TOUCH-2026`                                 |
| Produto / Linha     | [Nome do produto — ex.: iDFace 3.5"]                              |
| Versão de Software  | [Versão alvo no formato definido abaixo — ex.: `8.6.0` ou `8.6.0-rc1`] |
| Responsável         | [Nome do responsável técnico]                                      |
| Data de Abertura    | DD/MM/AAAA                                                         |
| Data de Encerramento| DD/MM/AAAA (preencher ao encerrar)                                |

# Política de Versionamento

> Esta seção define a política de versionamento específica deste projeto. Os valores aqui definidos são referenciados pelo P004 durante o processo de release.

## Identificador do Produto (PROD)

| Campo | Valor                                              |
|-------|----------------------------------------------------|
| PROD  | [Número identificador do produto — ex.: `8`, `12`] |

O `PROD` identifica este produto no esquema de versionamento e **nunca é alterado** após definido. É o primeiro componente de todas as versões deste produto.

## Formato da Versão

O formato adotado para este projeto é:

```
PROD.MAJOR.MINOR[-sufixo]
```

> O formato acima é sugerido. Se este projeto adotar um formato diferente, descrever aqui e justificar o desvio.

O sufixo é [**opcional** / **não utilizado** — escolher e remover a outra opção].

## Sufixos de Pré-Release

> Preencher apenas se o projeto utilizar sufixos. Remover esta seção caso contrário.

| Sufixo         | Significado         | Critério de uso                                                      |
|----------------|---------------------|----------------------------------------------------------------------|
| `-rc1`, `-rc2` | Release Candidate   | [ex.: candidata a release após testes de integração aprovados]       |
| `-beta`        | Beta                | [ex.: versão para testes em campo controlado antes do release geral] |
| [outro]        | [descrição]         | [critério de aplicação]                                              |

Versões com sufixo não devem ser distribuídas em campo como release oficial.

## Critérios de Incremento

### MAJOR

Incrementar `MAJOR` quando:

- [Critério 1 — ex.: mudança de protocolo de comunicação incompatível com versões anteriores]
- [Critério 2 — ex.: alteração significativa de comportamento ou interface visível ao usuário final]
- [Critério 3]

### MINOR

Incrementar `MINOR` quando:

- [Critério 1 — ex.: nova funcionalidade adicionada]
- [Critério 2 — ex.: correção de bug]
- [Critério 3]

# Objetivo

[Descrever de forma objetiva o que este projeto entrega: o que está sendo desenvolvido, investigado ou especificado, e qual o resultado esperado ao final. 2 a 3 parágrafos.]

# Escopo

[Definir o que está dentro e fora do escopo deste projeto. Ser explícito sobre o que **não** será coberto evita expectativas incorretas.]

**Dentro do escopo:**
- [Item 1]
- [Item 2]

**Fora do escopo:**
- [Item que poderia parecer incluído mas não está]

# Contexto e Justificativa

[Descrever o contexto que motivou este projeto: histórico de ocorrências, demanda de produto, requisito regulatório, troca de componente, etc. Incluir versões de HW/FW relevantes, dependências externas e qualquer restrição conhecida.]

- [Contexto técnico — ex.: "CTP FT6336G foi substituído pelo FT6446G a partir do lote 24XX"]
- [Motivação — ex.: "Aumento de RMAs por falha em touchscreen em campo"]
- [Restrições — ex.: "Deve ser compatível com FW V8 sem mudança de protocolo"]

# Requisitos de Alto Nível

> Requisitos que definem o que o projeto deve entregar. Use **DEVE** para obrigatório, **PODE** para recomendado. Para projetos com muitos requisitos, detalhar em `[PROJ]-D002`.

| ID      | Categoria      | Descrição                                              | Prioridade |
|---------|----------------|--------------------------------------------------------|------------|
| REQ-001 | [Categoria]    | O sistema DEVE [comportamento esperado mensurável].    | Alta       |
| REQ-002 | [Categoria]    |                                                        | Média      |

**Categorias:** Funcional · Interface · Desempenho · Compatibilidade · Diagnóstico · Segurança

# Critérios de Aceitação

> Condições mensuráveis que definem quando o projeto está concluído. Devem ser verificáveis pelo F001.

| ID Req. | Critério de Aceitação                                     | Método de Verificação            |
|---------|-----------------------------------------------------------|----------------------------------|
| REQ-001 | [Critério mensurável — ex.: taxa de detecção 100%]        | [Teste funcional / inspeção]     |
| REQ-002 |                                                           |                                  |

# Documentos do Projeto

> Esta seção é o índice central do projeto. Atualizar sempre que um novo documento for criado ou mudar de status.

| Código           | Título                                      | Status      | Localização no repositório                  |
|------------------|---------------------------------------------|-------------|---------------------------------------------|
| `[PROJ]-D001`    | Especificação de Projeto — [Nome]           | Rascunho    | `projects/[PROJ]/D001-especificacao_projeto.md` |
| `[PROJ]-D002`    | Especificação de Requisitos                 | —           | `projects/[PROJ]/D002-requisitos.md`        |
| `[PROJ]-D003`    | Descrição da Arquitetura de Software        | —           | `projects/[PROJ]/D003-arquitetura.md`       |
| `[PROJ]-D004`    | Relatório de Encerramento                   | —           | `projects/[PROJ]/D004-encerramento.md`      |
| `[PROJ]-F001`    | Rastreabilidade e Testes                    | —           | `projects/[PROJ]/F001-rtm_testes.md`        |
| `[PROJ]-ANX-001` | [Descrição do Anexo]                        | —           | `projects/[PROJ]/assets/ANX-001.png`        |

> Remover linhas de documentos opcionais que não serão criados neste projeto.

**Status válidos:** `Rascunho` · `Em Revisão` · `Aprovado` · `Em Execução` · `Concluído` · `Arquivado`

# Observações e Pendências

- [Decisão em aberto que ainda precisa ser tomada]
- [Item bloqueado aguardando informação externa]
- [Ponto de atenção a monitorar durante o projeto]

# Anexos

| ID Anexo | Descrição                        | Localização                      |
|----------|----------------------------------|----------------------------------|
| ANX-001  | [Descrição da evidência ou doc]  | `assets/ANX-001.png`             |
