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
| xelatex | [MiKTeX](https://miktex.org/) ou [TeX Live](https://tug.org/texlive/) | `brew install --cask mactex` | `apt install texlive-xetex texlive-latex-extra texlive-fonts-extra` |
| Liberation Sans | [baixar e instalar manualmente](https://github.com/liberationfonts/liberation-fonts/releases) | (já incluso) | `apt install fonts-liberation` |
| make | `winget install ezwinports.make` | (já incluso) | (já incluso) |
| sh.exe (exigido pelo make) | [Git for Windows](https://git-scm.com/download/win) | — | — |
| entr (opcional) | sem versão nativa — ver nota abaixo | `brew install entr` | `apt install entr` |

### Rodando no Windows nativamente

As receitas do Makefile usam sintaxe de shell Unix (`mkdir -p`, `rm -f`, `command -v`),
então o `make` no Windows precisa de um `sh.exe` no PATH — por isso o **Git for
Windows** é necessário mesmo sem WSL.

1. Instale o [Git for Windows](https://git-scm.com/download/win).
2. Instale as demais dependências:
   ```powershell
   winget install JohnMacFarlane.Pandoc
   winget install ezwinports.make
   ```
   > **Não use `winget install GnuWin32.Make`** — é um pacote antigo (make 3.81) e em vários
   > casos não registra o `make.exe` no PATH corretamente, mesmo depois de reabrir o terminal.
   > Se `ezwinports.make` também não aparecer no PATH, use o Chocolatey como alternativa:
   > `choco install make`.
3. **Feche e reabra o Git Bash** após instalar (o PATH só é atualizado em uma sessão nova). Confirme com `make --version`.
4. Instale um motor LaTeX com `xelatex`: [MiKTeX](https://miktex.org/) ou [TeX Live](https://tug.org/texlive/).
5. Instale a fonte **Liberation Sans** manualmente ([download](https://github.com/liberationfonts/liberation-fonts/releases)): botão direito no `.ttf` → "Instalar para todos os usuários".
6. Rode os comandos a partir do **Git Bash**, aberto já na pasta do repositório (não cmd.exe
   nem PowerShell): no Explorer de Arquivos, dentro da pasta do repo, clique com o botão
   direito → "Mostrar mais opções" → **"Open Git Bash Here"**.
   ```bash
   make check
   make
   ```

**Limitações conhecidas:**
- `make check` não confere a fonte Liberation Sans automaticamente no Windows (`fc-list` não existe) — confirme a instalação manualmente.
- `make watch` não funciona no Windows nativo (`entr` não tem porte para Windows). Use o WSL2 para esse comando específico, ou rode `make` manualmente após cada alteração.
- Na primeira execução do `make`, o MiKTeX pode abrir prompts perguntando se deve instalar pacotes LaTeX que faltam (ex.: `fontspec`, `unicode-math`) — aceite a instalação automática ("Install packages on-the-fly"). Isso só acontece uma vez por pacote; as próximas execuções não pedem de novo.
- Caracteres especiais (ex.: `→`) podem aparecer como `â†’` na saída do `make` no Git Bash — é só a codificação do terminal, não afeta o PDF gerado.

**Erro `LaTeX Error: No counter 'none' defined` (tabela via `\begin{longtable}`):**
Acontece quando o MiKTeX instala pacotes on-the-fly com o índice de pacotes desatualizado
(mensagem `xelatex: major issue: So far, no MiKTeX administrator has checked for updates.`)
— o `caption`/`longtable` instalado fica incompatível. Corrija atualizando os pacotes do
MiKTeX **antes** de rodar `make` de novo:
- Via MiKTeX Console (GUI): aba **Updates** → "Check for updates" → "Update now".
- Via linha de comando:
  ```bash
  miktex packages update
  ```
Depois de atualizar, rode `make clean && make` novamente.

> **Alternativa:** para um ambiente idêntico ao CI (Ubuntu), use **WSL2** (`wsl --install`) e siga as instruções de instalação do Linux acima dentro do terminal Ubuntu.

---

## CI/CD

Merge de PR `develop` → `main` (ou disparo manual via `workflow_dispatch`) → GitHub Actions gera os PDFs automaticamente → disponíveis como artefatos do run por 30 dias (não são commitados de volta no repositório).
