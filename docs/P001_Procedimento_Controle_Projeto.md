---
title: "Procedimento de Controle de Projeto"
doc-id: "P001"
doc-version: "01"
date: "DD/MM/AAAA"
author:
  - "[Nome do Autor]"
reviewed-by: "[Nome do Revisor]"
approved-by: "[Nome do Aprovador]"
status: "Aprovado"
product: "Engenharia de Produto — Control iD"
area: "Engenharia de Produto"
---

# Histórico de Revisões

| Versão | Data       | Autor        | Descrição                |
|--------|------------|--------------|--------------------------|
| 01     | DD/MM/AAAA | [Autor]      | Versão inicial.          |

# Objetivo

Este procedimento define o fluxo de controle de projetos de desenvolvimento de produto na Control iD. Ele estabelece quais documentos devem ser criados, em que ordem, como identificá-los e como se relacionam entre si para garantir rastreabilidade do início ao fim do ciclo de desenvolvimento.

O modelo é baseado nos princípios de rastreabilidade da IEC 62304, adaptado para projetos não regulados pela norma — sem análise de risco médico.

# Escopo

Aplica-se a todos os projetos de desenvolvimento de produto (firmware, hardware ou software embarcado), incluindo:

- Novos produtos ou novas linhas
- Correções relevantes que afetem o comportamento do produto em campo
- Investigações formais de falha que resultem em mudança de produto
- Atualizações de especificação ou troca de componentes

# Nomenclatura e Identificação de Documentos

Todos os documentos seguem o padrão abaixo. O número sequencial é atribuído dentro de cada projeto e o código completo inclui o identificador do projeto.

> **Exemplo:** `iDFace-D001`, `iDFace-F001`, `iDFace-P001`

| Prefixo | Tipo                   | Descrição                                                                 | Formato     |
|---------|------------------------|---------------------------------------------------------------------------|-------------|
| `PXXX`  | Procedimento           | Documentos normativos que definem como trabalhar. Ex: `P001`, `P002`.    | Markdown    |
| `DXXX`  | Especificação          | Documentos de especificação, investigação e relatório. Ex: `D001`.       | Markdown    |
| `FXXX`  | Formulário             | Planilhas de rastreabilidade, logs e registros. Ex: `F001`.              | Markdown    |
| `AXXX`  | Anexo                  | Evidências, imagens, arquivos de suporte referenciados por outros docs.  | Qualquer    |

> **Nome do arquivo:** `[PROJ]-[CODIGO]_[titulo-curto].md`
> **Exemplo:** `iDFace-D001_investigacao-touchscreen.md`

# Documentos Obrigatórios por Projeto

| Código        | Título                                 | Conteúdo principal                                              | Obrigatoriedade      |
|---------------|----------------------------------------|-----------------------------------------------------------------|----------------------|
| `[PROJ]-P001` | Procedimento de Controle de Projeto    | Fluxo, documentos, responsabilidades. Copiar este arquivo.     | Obrigatório          |
| `[PROJ]-D001` | Especificação / Investigação           | Requisitos, análise de falhas, critérios de aceitação.          | Obrigatório          |
| `[PROJ]-F001` | Rastreabilidade e Testes               | RTM, log de testes, registro de anomalias.                      | Obrigatório          |
| `[PROJ]-D002` | Relatório de Encerramento              | Resultados finais, lições aprendidas, status dos requisitos.    | Recomendado          |
| `[PROJ]-AXXX` | Anexos                                 | Fotos, logs, capturas de tela. Referenciar no D001 ou F001.    | Conforme necessário  |

# Fluxo de Trabalho

| # | Etapa                          | Atividade                                                                                                    | Documento gerado / atualizado |
|---|--------------------------------|--------------------------------------------------------------------------------------------------------------|-------------------------------|
| 1 | Abertura do Projeto            | Criar pasta no repositório. Copiar templates P001, D001, F001. Atribuir código do projeto.                  | P001 (cópia do template)      |
| 2 | Levantamento de Requisitos     | Preencher a Seção "Requisitos" do D001 com ID único, categoria e critério de aceitação para cada requisito.  | D001                          |
| 3 | Registro na RTM                | Para cada `REQ-NNN` do D001, adicionar linha na RTM do F001 com módulo afetado e ID do caso de teste.        | F001 — RTM                    |
| 4 | Especificação / Investigação   | Descrever causa raiz, solução proposta ou especificação técnica por categoria no D001.                        | D001                          |
| 5 | Criação dos Casos de Teste     | Para cada requisito na RTM, criar o caso de teste no F001 com setup, passos e resultado esperado.            | F001 — Log de Testes          |
| 6 | Execução dos Testes            | Executar testes. Preencher resultado obtido e Pass/Fail. Registrar evidências como Anexos (`AXXX`).          | F001 — Log de Testes          |
| 7 | Registro de Anomalias          | Qualquer divergência deve ser aberta no F001 com causa raiz e ação corretiva.                                | F001 — Anomalias              |
| 8 | Verificação de Fechamento      | Confirmar no Resumo do F001: todas as anomalias Alta resolvidas? Taxa de pass atingida?                      | F001 — Resumo                 |
| 9 | Encerramento                   | Criar D002. Arquivar documentos. Fechar o projeto.                                                           | D002                          |

# Como Preencher os Documentos

## D001 — Especificação / Investigação

> **Template:** copiar `docs/D001_Template.md` e renomear para `projects/[PROJ]/D001_[titulo].md`

| Seção                        | O que preencher                                                                               | Exemplo                                                             |
|------------------------------|-----------------------------------------------------------------------------------------------|---------------------------------------------------------------------|
| Front matter YAML            | `doc-id`, `title`, `date`, `author`, `status`                                                | `doc-id: "iDFace-D001"`, `status: "Em Revisão"`                   |
| Objetivo                     | 1–3 parágrafos sobre o que este documento cobre e por quê.                                   | "Investigar falhas em touchscreens que geraram RMAs..."            |
| Considerações                | Contexto técnico: versões HW/FW, mudanças recentes, limitações de escopo.                    | "CTP antigo: FT6336G (substituído em 2024)"                        |
| Amostras / Escopo            | Tabela com ID, versão HW/FW, lote e data.                                                    | `A1 \| 3 frontais \| CTP Atual \| Lote 24XX`                       |
| Requisitos                   | Tabela com `REQ-NNN`, categoria, descrição testável com **SHALL**, prioridade.               | `REQ-001 \| Diagnóstico \| Sistema SHALL detectar flat...`          |
| Análise                      | Por categoria: comportamento observado, causa raiz, encaminhamento.                           | "F3: Flat defeituoso → eletrodo danificado → detectado via 8.4.0" |
| Critérios de Aceitação       | Critério mensurável por requisito.                                                            | "REQ-001: Mensagem exibida em 100% dos casos com flat danificado"  |
| Distribuição de Resultados   | Tabela resumo com amostras, categorias e status após testes.                                  | `A1 \| 3 unid. \| F3 \| Resolvido`                                 |
| Anexos                       | Tabela com `ANX-NNN`, descrição e caminho/link.                                               | `ANX-001 \| Foto do flat danificado \| assets/ANX-001.png`         |

## F001 — Rastreabilidade e Testes

> **Template:** copiar `docs/F001_Template.md` e renomear para `projects/[PROJ]/F001_[titulo].md`

O F001 tem quatro seções. Preencha nesta ordem:

| Seção          | Quando preencher                                         | Dica                                                                  |
|----------------|----------------------------------------------------------|-----------------------------------------------------------------------|
| RTM            | Ao criar requisitos no D001 (Etapa 3)                    | Status deve refletir o resultado do Log de Testes.                   |
| Log de Testes  | Antes de executar (criar caso) e durante (preencher)     | Setup claro o suficiente para ser repetido por outra pessoa.         |
| Anomalias      | Ao encontrar qualquer divergência nos testes (Etapa 7)   | Severidade Alta bloqueia o encerramento do projeto.                  |
| Resumo         | Leitura — não editar; contar manualmente ou via script   | Checar antes de encerrar: tudo verde?                                |

# Regras Gerais

## Rastreabilidade

- Todo requisito no D001 deve ter ao menos um caso de teste no F001.
- Todo caso de teste deve referenciar o `REQ-NNN` que verifica.
- Toda anomalia deve referenciar o caso de teste e o requisito afetados.
- Evidências devem ser registradas como Anexos e referenciadas no documento.

## Revisão e Aprovação

- Documentos devem ter pelo menos uma revisão antes de ser marcados como **Aprovado**.
- A aprovação é registrada no front matter YAML (`approved-by`, `status: "Aprovado"`).
- Versão incrementa em 01 a cada revisão: `01`, `02`, `03`...
- Cada revisão gera um commit separado com mensagem descritiva:
  `docs(D001): adiciona requisitos REQ-003 a REQ-005`

## Estrutura de Pastas no Repositório

```
repo/
├── docs/
│   ├── _template/          ← template LaTeX e logo (não editar)
│   ├── _output/            ← PDFs gerados (não commitar manualmente)
│   ├── P001_Procedimento.md
│   ├── D001_Template.md    ← template em branco para copiar
│   └── F001_Template.md    ← template em branco para copiar
├── projects/
│   └── [PROJ]-[NOME]/
│       ├── D001_[titulo].md
│       ├── F001_[titulo].md
│       └── assets/         ← ANX-001.png, ANX-002.png ...
├── .github/
│   └── workflows/
│       └── build-docs.yml  ← CI gera PDFs automaticamente
└── Makefile
```

## Critério de Encerramento

O projeto só pode ser formalmente encerrado quando:

1. Todos os requisitos estiverem com status **Pass** ou **N/A** na RTM.
2. Não houver anomalias abertas de severidade **Alta**.
3. O D002 (relatório de encerramento) estiver preenchido e com status **Aprovado**.

# Exemplo Completo — Projeto iDFace Touchscreen

## Identificação do Projeto

| Campo              | Valor                                                      |
|--------------------|------------------------------------------------------------|
| Código do Projeto  | `iDFace-TOUCH-2026`                                        |
| Produto            | iDFace 3.5"                                                |
| Escopo             | Investigação de falhas em painéis touchscreen              |
| Responsável        | Mateus Mangueira                                           |
| Data de Abertura   | 08/05/2026                                                 |

## Documentos Criados

| Código             | Título                                        | Status        |
|--------------------|-----------------------------------------------|---------------|
| `iDFace-P001`      | Procedimento de Controle de Projeto           | Aprovado      |
| `iDFace-D001`      | Investigação de Falhas em Painéis Touchscreen | Aprovado      |
| `iDFace-F001`      | Rastreabilidade e Testes — Touchscreen        | Em Execução   |
| `iDFace-ANX-001`   | Foto — Dano no flat do CTP                    | Arquivado     |
| `iDFace-ANX-002`   | Foto — Mensagem de detecção de falha          | Arquivado     |

## Requisitos Levantados

| ID       | Categoria      | Descrição                                                                              | Prioridade | Status  |
|----------|----------------|----------------------------------------------------------------------------------------|------------|---------|
| REQ-001  | Diagnóstico    | O sistema SHALL detectar flat defeituoso no CTP e exibir mensagem ao usuário.          | Alta       | Pass    |
| REQ-002  | Compatibilidade| O FW V8 SHALL suportar CTP FT6336G a partir da versão 8.4.0.                          | Alta       | Pass    |
| REQ-003  | Diagnóstico    | O sistema SHALL identificar CTP com I2C inoperante e registrar no log de eventos.      | Média      | Pendente|

## Anomalias Registradas

| ID       | Req.    | Descrição                                                   | Severidade | Status    |
|----------|---------|-------------------------------------------------------------|------------|-----------|
| ANO-001  | REQ-001 | Flat defeituoso não detectado com FW < 8.4.0.               | Alta       | Resolvida |
| ANO-002  | REQ-002 | CTP antigo não funciona em V8 antes da versão 8.4.0.        | Alta       | Resolvida |

# Referências

- IEC 62304:2006+AMD1:2015 — Medical device software: Software life cycle processes (adaptado)
- Templates: `docs/D001_Template.md`, `docs/F001_Template.md`
- Repositório: [link para pasta compartilhada / GitHub]
