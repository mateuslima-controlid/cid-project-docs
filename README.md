# Control iD — Sistema de Documentação de Projetos

Documentação de projetos de engenharia de produto versionada em Git e publicada como PDF.

## Como funciona

- Documentos escritos em **Markdown** (editável por qualquer pessoa)
- Versionados no **Git** (diff legível, histórico claro, revisão por PR)
- Convertidos para **PDF** via **Pandoc + XeLaTeX** com visual Control iD
- CI gera os PDFs automaticamente a cada push

## Início rápido

### 1. Verificar dependências

```bash
make check
```

### 2. Criar um novo projeto

```bash
# Criar pasta do projeto
mkdir -p projects/MEU-PROJETO-2026/assets

# Copiar templates
cp docs/D001_Template.md projects/MEU-PROJETO-2026/D001_meu-titulo.md
cp docs/F001_Template.md projects/MEU-PROJETO-2026/F001_rtm-testes.md

# Preencher front matter e conteúdo, depois gerar PDF
make
```

### 3. Gerar PDFs

```bash
make          # todos os documentos
make clean    # remover PDFs
make watch    # regenerar ao salvar (requer entr)
```

PDFs são gerados em `docs/_output/`.

## Documentos disponíveis

| Documento | Descrição |
|-----------|-----------|
| [`docs/P001_Procedimento_Controle_Projeto.md`](docs/P001_Procedimento_Controle_Projeto.md) | Guia completo do fluxo de trabalho |
| [`docs/D001_Template.md`](docs/D001_Template.md) | Template para especificações e investigações |
| [`docs/F001_Template.md`](docs/F001_Template.md) | Template para RTM, testes e anomalias |

## Exemplo

Veja o projeto de exemplo em [`projects/iDFace-TOUCH-2026/`](projects/iDFace-TOUCH-2026/).

## Dependências

| Ferramenta | Windows | Mac | Linux |
|------------|---------|-----|-------|
| pandoc | `winget install JohnMacFarlane.Pandoc` | `brew install pandoc` | `apt install pandoc` |
| xelatex | [TeX Live](https://tug.org/texlive/) | `brew install --cask mactex` | `apt install texlive-xetex texlive-latex-extra texlive-fonts-extra` |
| Liberation Sans | (já incluso) | (já incluso) | `apt install fonts-liberation` |
| make | `winget install GnuWin32.Make` | (já incluso) | (já incluso) |

> **Windows:** recomenda-se usar **WSL2 (Ubuntu)** para ter o ambiente idêntico ao CI.

## CI/CD

Push para `main` ou `develop` → GitHub Actions gera PDFs automaticamente → PDFs disponíveis como artefatos por 30 dias → em push para `main`, PDFs são commitados em `docs/_output/`.
