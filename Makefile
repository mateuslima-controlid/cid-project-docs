# ─────────────────────────────────────────────────────────────────────────────
# Control iD — Makefile para geração de PDFs
#
# Uso:
#   make                  → gera todos os PDFs
#   make docs/P001...pdf  → gera um documento específico
#   make watch            → regenera automaticamente ao salvar (requer entr)
#   make clean            → remove PDFs gerados
#   make check            → verifica dependências
# ─────────────────────────────────────────────────────────────────────────────

TEMPLATE     := docs/_template/controlid.latex
TEMPLATE_DIR := docs/_template
PANDOC_FLAGS := --pdf-engine=xelatex \
                --template=$(TEMPLATE) \
                -V template-dir=$(TEMPLATE_DIR) \
                -V colorlinks=true \
                --toc \
                --toc-depth=3 \
                -V toc-title="Índice"

OUTPUT_DIR   := docs/_output

# ── Descoberta automática de fontes .md ──────────────────────────────────────
# Todos os .md em docs/ e projects/*/ viram PDFs em docs/_output/
MD_DOCS      := $(wildcard docs/*.md) $(wildcard projects/*/*.md)
PDF_TARGETS  := $(patsubst %.md, $(OUTPUT_DIR)/%.pdf, $(notdir $(MD_DOCS)))

.PHONY: all clean check watch help

all: $(OUTPUT_DIR) $(PDF_TARGETS)
	@echo ""
	@echo "✓ PDFs gerados em $(OUTPUT_DIR)/"

$(OUTPUT_DIR):
	mkdir -p $(OUTPUT_DIR)

# Regra genérica: qualquer .md → PDF correspondente em _output/
# Procura o .md em docs/ e projects/*/
$(OUTPUT_DIR)/%.pdf: docs/%.md $(TEMPLATE)
	@echo "  → $<"
	@pandoc $< $(PANDOC_FLAGS) -o $@

$(OUTPUT_DIR)/%.pdf: projects/*/%.md $(TEMPLATE)
	@echo "  → $<"
	@$(eval SRC := $(wildcard projects/*/$*.md))
	@pandoc $(SRC) $(PANDOC_FLAGS) -o $@

clean:
	rm -f $(OUTPUT_DIR)/*.pdf
	@echo "PDFs removidos."

# ── Verificação de dependências ───────────────────────────────────────────────
check:
	@echo "Verificando dependências..."
	@command -v pandoc    >/dev/null 2>&1 && echo "  ✓ pandoc"    || echo "  ✗ pandoc não encontrado"
	@command -v xelatex   >/dev/null 2>&1 && echo "  ✓ xelatex"   || echo "  ✗ xelatex não encontrado (instale texlive-xetex ou MiKTeX)"
ifeq ($(OS),Windows_NT)
	@echo "  ! Liberation Sans: fc-list não existe no Windows, confira manualmente (Painel de Controle > Fontes)"
else
	@fc-list | grep -qi "liberation sans" && echo "  ✓ Liberation Sans" || echo "  ✗ Liberation Sans não encontrado (instale fonts-liberation)"
endif
	@test -f $(TEMPLATE)  && echo "  ✓ template"  || echo "  ✗ template não encontrado"

# ── Watch mode (requer entr: brew install entr / apt install entr) ────────────
# entr não tem versão para Windows — no Windows nativo, use WSL2 para este alvo.
watch:
ifeq ($(OS),Windows_NT)
	@echo "make watch requer 'entr', que não tem versão para Windows nativo."
	@echo "Use o WSL2 (Ubuntu) para este comando, ou rode 'make' manualmente apos salvar."
else
	@find docs projects -name "*.md" | entr -c make all
endif

help:
	@echo "Control iD — Gerador de Documentos"
	@echo ""
	@echo "Comandos:"
	@echo "  make          Gera todos os PDFs"
	@echo "  make clean    Remove PDFs gerados"
	@echo "  make check    Verifica dependências"
	@echo "  make watch    Regenera ao salvar (requer entr)"
	@echo ""
	@echo "Adicionar novo documento:"
	@echo "  1. Crie docs/D002_meu_doc.md ou projects/PROJ/D001_nome.md"
	@echo "  2. Inclua o front matter YAML no topo (veja docs/D001_Template.md)"
	@echo "  3. make"
