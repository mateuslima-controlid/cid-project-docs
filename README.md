# Control iD — Sistema de Documentação de Projetos

Documentação de projetos de engenharia de produto versionada em Git e publicada como PDF.

## Como funciona

- Documentos escritos em **Markdown** (editável por qualquer pessoa)
- Versionados no **Git** (diff legível, histórico claro, revisão por PR)
- Convertidos para **PDF** via **Pandoc + XeLaTeX** com visual Control iD
- CI gera os PDFs automaticamente a cada push

---

## Criar um novo projeto

### 1. Criar a pasta do projeto

```bash
mkdir -p projects/[PROJ]-[NOME]/assets
```

### 2. Copiar os templates necessários

Todo projeto começa com D001 e F001. Os demais são opcionais.

```bash
PROJ="IDF-TouchFirmware-2026"

# Obrigatórios
cp docs/templates/D001-Especificacao_Projeto-TEMPLATE.md   projects/$PROJ/D001_especificacao-projeto.md
cp docs/templates/F001-Formulario_Rastreabilidade-TEMPLATE.md  projects/$PROJ/F001_rtm-testes.md

# Opcionais (se o projeto tiver requisitos complexos ou arquitetura documentada)
cp docs/templates/D002-Especificacao_Requisitos-TEMPLATE.md  projects/$PROJ/D002_especificacao-requisitos.md
cp docs/templates/D003-Arquitetura_Software-TEMPLATE.md       projects/$PROJ/D003_arquitetura.md
```

### 3. Preencher o D001

Edite `projects/$PROJ/D001_especificacao-projeto.md`:
- Front matter YAML (título, doc-id, versão, autor, status)
- Identificação, Objetivo, Escopo
- Política de Versionamento (defina PROD e critérios)
- Adicione o projeto na tabela "Documentos do Projeto" conforme os arquivos criados

### 4. Gerar os PDFs

```bash
make          # todos os documentos
make check    # verificar dependências instaladas
make clean    # remover PDFs gerados
make watch    # regenerar ao salvar (requer entr)
```

PDFs são gerados em `docs/_output/`.

---

## Estrutura do repositório

```
repo/
├── docs/
│   ├── _template/           ← template LaTeX e logo (não editar)
│   ├── _output/             ← PDFs gerados (não commitar manualmente)
│   ├── templates/
│   │   ├── D001-Especificacao_Projeto-TEMPLATE.md
│   │   ├── D002-Especificacao_Requisitos-TEMPLATE.md
│   │   ├── D003-Arquitetura_Software-TEMPLATE.md
│   │   └── F001-Formulario_Rastreabilidade-TEMPLATE.md
│   ├── P001-Procedimento_Controle_Projeto.md
│   ├── P002-Plano_Desenvolvimento_Software.md
│   ├── P003-Procedimento_Testes_VV.md
│   └── P004-Procedimento_Integracao_Release.md
├── projects/
│   └── [PROJ]-[NOME]/
│       ├── D001_especificacao-projeto.md
│       ├── D002_especificacao-requisitos.md   ← opcional
│       ├── D003_arquitetura.md                ← opcional
│       ├── F001_rtm-testes.md
│       └── assets/
├── Makefile
├── CLAUDE.md
└── README.md
```

---

## Documentos de referência

### Procedimentos

| Arquivo | Título | Quando usar |
|---------|--------|-------------|
| [`P001`](docs/P001-Procedimento_Controle_Projeto.md) | Controle de Projeto | Sempre — procedimento raiz |
| [`P002`](docs/P002-Plano_Desenvolvimento_Software.md) | Plano de Desenvolvimento | Para todo desenvolvimento com Git e Jira |
| [`P003`](docs/P003-Procedimento_Testes_VV.md) | Testes, Verificação e Validação | Para definir tipos de teste e critérios V&V |
| [`P004`](docs/P004-Procedimento_Integracao_Release.md) | Integração e Release | Para merge de branches e publicação de releases |

### Templates

| Arquivo | Título | Obrigatório |
|---------|--------|-------------|
| [`D001`](docs/templates/D001-Especificacao_Projeto-TEMPLATE.md) | Especificação de Projeto | Sim — primeiro documento de todo projeto |
| [`D002`](docs/templates/D002-Especificacao_Requisitos-TEMPLATE.md) | Especificação de Requisitos | Opcional — para requisitos complexos |
| [`D003`](docs/templates/D003-Arquitetura_Software-TEMPLATE.md) | Arquitetura de Software | Opcional — para arquitetura documentada |
| [`F001`](docs/templates/F001-Formulario_Rastreabilidade-TEMPLATE.md) | Rastreabilidade e Testes | Sim — RTM, log de testes e anomalias |

---

## Dependências

| Ferramenta | Windows | Mac | Linux |
|------------|---------|-----|-------|
| pandoc | `winget install JohnMacFarlane.Pandoc` | `brew install pandoc` | `apt install pandoc` |
| xelatex | [TeX Live](https://tug.org/texlive/) | `brew install --cask mactex` | `apt install texlive-xetex texlive-latex-extra texlive-fonts-extra` |
| Liberation Sans | (já incluso) | (já incluso) | `apt install fonts-liberation` |
| make | `winget install GnuWin32.Make` | (já incluso) | (já incluso) |
| entr (opcional) | — | `brew install entr` | `apt install entr` |

> **Windows:** recomenda-se usar **WSL2 (Ubuntu)** para ter o ambiente idêntico ao CI.

---

## CI/CD

Push para `main` ou `develop` → GitHub Actions gera PDFs automaticamente → PDFs disponíveis como artefatos por 30 dias → em push para `main`, PDFs são commitados em `docs/_output/`.
