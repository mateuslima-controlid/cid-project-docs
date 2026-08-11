# CLAUDE.md — Contexto para Claude Code

> Este arquivo é lido automaticamente pelo Claude Code (VSCode) ao abrir o repositório.
> Ele define o propósito do projeto, as convenções adotadas e as tarefas mais comuns.

---

## O que é este repositório

Sistema de documentação de projetos de engenharia de produto da **Control iD**.

Os documentos são escritos em **Markdown**, versionados no Git e convertidos para **PDF** via **Pandoc + XeLaTeX** usando o template `docs/_template/controlid.latex`. O CI (GitHub Actions) gera os PDFs automaticamente a cada push.

---

## Estrutura do repositório

```
repo/
├── docs/
│   ├── _template/
│   │   ├── controlid.latex   ← template LaTeX com visual Control iD (NÃO EDITAR)
│   │   └── logo.png          ← logo Control iD (NÃO EDITAR)
│   ├── _output/              ← PDFs gerados (não commitar manualmente)
│   ├── P001_Procedimento_Controle_Projeto.md      ← controle de projeto
│   ├── P002_Plano_Desenvolvimento_Software.md     ← git, branches, PR, code review
│   ├── P003_Procedimento_Testes_VV.md             ← tipos de teste, V&V
│   ├── P004_Procedimento_Integracao_Release.md    ← merge, versionamento, release
│   ├── D001_Template.md      ← template: especificação / investigação técnica
│   ├── D002_Template_Especificacao_Requisitos.md  ← template: SRS (requisitos)
│   ├── D003_Template_Arquitetura_Software.md      ← template: arquitetura de software
│   └── F001_Template.md      ← template: rastreabilidade e testes
├── projects/
│   └── [PROJ]-[NOME]/        ← uma pasta por projeto
│       ├── D001_[titulo].md
│       ├── D002_[titulo].md  ← opcional, para projetos com requisitos complexos
│       ├── D003_[titulo].md  ← opcional, para projetos com arquitetura documentada
│       ├── F001_[titulo].md
│       └── assets/           ← ANX-001.png, ANX-002.png ...
├── .github/workflows/
│   └── build-docs.yml        ← CI gera PDFs no push
├── Makefile
└── CLAUDE.md                 ← este arquivo
```

---

## Convenções de nomenclatura

| Prefixo | Tipo          | Exemplo de arquivo                              |
|---------|---------------|-------------------------------------------------|
| `PXXX`  | Procedimento  | `P001_Procedimento_Controle_Projeto.md`         |
| `DXXX`  | Especificação | `D001_investigacao-touchscreen.md`              |
| `FXXX`  | Formulário    | `F001_rtm-testes-touchscreen.md`                |
| `AXXX`  | Anexo         | `assets/ANX-001.png`                            |

Nome completo de arquivo: `[PROJ]-[CODIGO]_[titulo-em-kebab-case].md`

---

## Front matter YAML obrigatório

Todo documento `.md` deve começar com este bloco YAML:

```yaml
---
title: "Título do Documento"
doc-id: "[PROJ]-D001"
doc-version: "01"
date: "DD/MM/AAAA"
author:
  - "Nome do Autor"
reviewed-by: "Nome do Revisor"
approved-by: "Nome do Aprovador"
status: "Rascunho"          # Rascunho | Em Revisão | Aprovado
product: "Nome do Produto"
area: "Engenharia de Produto"
---
```

Campos obrigatórios: `title`, `doc-id`, `doc-version`, `date`, `status`.

---

## Gerar PDFs

```bash
# Todos os documentos
make

# Verificar dependências instaladas
make check

# Limpar PDFs gerados
make clean

# Regenerar ao salvar (requer entr)
make watch
```

Os PDFs são gerados em `docs/_output/`.

---

## Tipos de documentos e quando criar cada um

### D001 — Especificação de Projeto
**Primeiro documento criado em todo projeto. Título fixo: "Especificação de Projeto — [Nome]".** Funciona como índice central do projeto durante todo o ciclo de vida.

Seções: Identificação do Projeto · Objetivo · Escopo · Contexto e Justificativa · **Requisitos de Alto Nível** · **Critérios de Aceitação** · **Documentos do Projeto** (índice) · Riscos e Dependências · Observações · Anexos

> Nome de arquivo fixo: `D001_especificacao-projeto.md`

### D002 — Especificação de Requisitos (SRS)
Usado para: projetos com requisitos mais complexos que exigem documento dedicado, separado da análise técnica. Formaliza requisitos funcionais, não funcionais, restrições e critérios de aceitação.

Seções: Identificação · Contexto · Stakeholders · Suposições · **Requisitos Funcionais** · **Requisitos Não Funcionais** · Critérios de Aceitação · Glossário · Anexos

### D003 — Descrição da Arquitetura de Software (SAD)
Usado para: documentar a arquitetura de software, decomposição em módulos, interfaces e decisões arquiteturais (ADRs).

Seções: Visão Geral · Contexto · **Módulos e Submódulos** · **Componentes Unitários** · Interfaces · **ADRs** · Rastreabilidade Req→Módulo · Riscos · Anexos

### F001 — Rastreabilidade e Testes
Usado para: acompanhar o ciclo de vida dos requisitos do D001/D002 durante o desenvolvimento e testes.

Seções: **RTM** (requisitos → casos de teste → status) · **Log de Testes** (um bloco por caso) · **Anomalias** (um bloco por divergência) · Resumo

### Procedimentos (PXXX)

| Procedimento | Título                                    | Quando usar                                           |
|--------------|-------------------------------------------|-------------------------------------------------------|
| P001         | Controle de Projeto                       | Sempre — procedimento raiz do ciclo de vida           |
| P002         | Plano de Desenvolvimento de Software      | Para todo desenvolvimento com Git e Jira              |
| P003         | Testes, Verificação e Validação           | Para definir tipos de teste e critérios de V&V        |
| P004         | Integração e Release                      | Para merge de branches e publicação de releases       |

---

## Convenções de conteúdo

### Requisitos (no D001 ou D002)
- Usar `DEVE` para obrigatório, `PODE` para recomendado
- IDs no formato `REQ-NNN` (REQ-001, REQ-002...) para funcionais; `RNF-NNN` para não funcionais (apenas no D002)
- Cada requisito = uma linha na tabela de requisitos E uma linha na RTM do F001

### Casos de teste (no F001)
- IDs no formato `TC-NNN`
- Cada caso de teste = um bloco `## TC-NNN — Título`
- Preencher setup e passos antes de executar; resultado obtido durante a execução

### Anomalias (no F001)
- IDs no formato `ANO-NNN`
- Cada anomalia = um bloco `## ANO-NNN — Título`
- Severidade `Alta` bloqueia o encerramento do projeto

### Tabelas
- Usar Markdown padrão GFM (pipe tables)
- Manter colunas alinhadas (não obrigatório, mas facilita o diff)

---

## Fluxo Git recomendado

```bash
# Novo projeto
git checkout -b projeto/iDFace-TOUCH-2026
mkdir -p projects/iDFace-TOUCH-2026/assets
cp docs/D001_Template.md projects/iDFace-TOUCH-2026/D001_especificacao-projeto.md
cp docs/F001_Template.md projects/iDFace-TOUCH-2026/F001_rtm-testes.md
# ... editar e commitar

# Mensagens de commit
git commit -m "docs(D001): abre projeto, define objetivo e escopo"
git commit -m "docs(D001): adiciona requisitos de alto nível REQ-001 a REQ-003"
git commit -m "docs(F001): cria RTM e casos de teste TC-001 e TC-002"
git commit -m "docs(F001): executa TC-001, resultado Pass"
git commit -m "docs(F001): abre ANO-001 - flat não detectado em FW < 8.4.0"
git commit -m "docs(F001): fecha ANO-001 - resolvido em FW 8.4.0"
git commit -m "docs(D001): atualiza índice de documentos com status final"
```

---

## Tarefas comuns que o Claude Code pode executar

### Criar novo projeto
```
Crie a estrutura de pasta para o projeto [NOME], com D001 e F001 baseados nos templates.
```

### Adicionar requisito
```
Adicione ao D001 do projeto iDFace-TOUCH-2026 o requisito:
Categoria: Compatibilidade
Descrição: O sistema DEVE suportar operação com temperatura ambiente entre 0°C e 50°C.
Prioridade: Média
```

### Criar caso de teste
```
Crie no F001 o caso de teste para REQ-003, com setup, passos e resultado esperado.
```

### Registrar anomalia
```
Abra uma anomalia no F001 para o TC-003:
resultado obtido foi "log não registra erro I2C", severidade Alta.
```

### Atualizar resumo do F001
```
Recalcule e atualize a seção Resumo do F001 com base nos status atuais de requisitos, testes e anomalias.
```

### Gerar PDF de um documento específico
```bash
make docs/_output/D001_investigacao-touchscreen.pdf
```

---

## Dependências para rodar localmente

| Ferramenta           | Instalar                                                |
|----------------------|---------------------------------------------------------|
| `pandoc`             | `winget install JohnMacFarlane.Pandoc` (Win) / `brew install pandoc` (Mac) / `apt install pandoc` (Linux) |
| `xelatex`            | MiKTeX ou TeX Live (Win/Mac) / `apt install texlive-xetex texlive-latex-extra texlive-fonts-extra` (Linux) |
| `Liberation Sans`    | instalar manualmente (Win) / já incluso (Mac) / `apt install fonts-liberation` (Linux) |
| `make`               | `winget install ezwinports.make` (Win, requer também Git for Windows para o `sh.exe`; **não** usar `GnuWin32.Make` — tem problemas de PATH) / já incluso Mac/Linux |
| `entr` (opcional)    | sem versão nativa (Win) / `brew install entr` (Mac) / `apt install entr` (Linux) — para `make watch` |

No **Windows nativo** (sem WSL), rode os comandos a partir do **Git Bash** — o `make`
depende de `sh.exe` para interpretar as receitas. `make check` não confere a fonte
Liberation Sans automaticamente (`fc-list` não existe no Windows) e `make watch` não
funciona (sem porte do `entr`). Para um ambiente idêntico ao CI, use WSL2 (Ubuntu).
Instruções completas: ver `README.md`.

---

## CI/CD — GitHub Actions

O workflow `.github/workflows/build-docs.yml`:

- Dispara apenas quando um PR de `develop` para `main` é **merged** (ou manualmente via `workflow_dispatch`) e arquivos `.md` ou o template mudaram — não roda em commits individuais nem em PR aberto/sincronizado
- Instala pandoc, texlive e fonts-liberation no runner Ubuntu
- Roda `make all`
- Salva os PDFs como artefatos do CI (30 dias) — não commita nada de volta no repositório em `docs/_output/`

---

## O que NÃO fazer

- Não editar `docs/_template/controlid.latex` ou `docs/_template/logo.png` sem alinhar com a equipe
- Não commitar PDFs em `docs/_output/` — baixe do artefato do run no GitHub Actions quando precisar
- Não usar `PODE` como sinônimo de `DEVE` nos requisitos — têm semântica diferente
- Não fechar um projeto com anomalias de severidade **Alta** abertas
