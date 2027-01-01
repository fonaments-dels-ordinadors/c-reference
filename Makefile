# SPDX-FileCopyrightText: 2027 Pedro J. Martinez-Ferrer
# SPDX-License-Identifier: CC-BY-NC-SA-4.0

# Usage:
# make        -> docs/index.html and docs/reference-{ca,es,en}.pdf
# make clean  -> removes contents of docs/

# Dependencies: pandoc, weasyprint, and poppler-utils (pdfinfo)

LANGS      := ca es en
WEASYPRINT := weasyprint
PANDOC     := pandoc -f markdown-smart-citations-auto_identifiers --columns=999 -s --embed-resources --css=css/style.css

all: docs/index.html $(LANGS:%=docs/reference-%.pdf)

docs/index.html: reference.md css/style.css $(wildcard fonts/*) | docs
	$(PANDOC) -M lang=ca $< -o $@

docs/reference-%.pdf: reference.md css/style.css $(wildcard fonts/*) | docs
	$(PANDOC) -M lang=$* --pdf-engine=$(WEASYPRINT) --pdf-engine-opt=-q $< -o $@
	@pdfinfo $@ | grep -q '^Pages: *2$$' || { echo "ERROR: $@ does not have 2 pages"; exit 1; }

docs:
	mkdir -p $@

clean:
	rm docs/*

.PHONY: all clean

# If a command fails (e.g. the page check), delete its output, so the next make tries again
.DELETE_ON_ERROR:
