# Makefile
# Junli Liu, 2025-12-10

BOOKS = isles abyss last sierra
DAT_FILES = $(addprefix results/, $(addsuffix .dat, $(BOOKS)))
PNG_FILES = $(addprefix results/figure/, $(addsuffix .png, $(BOOKS)))
REPORT = report/count_report.html

all: $(REPORT)

results/%.dat: data/%.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=$< --output_file=$@

results/figure/%.png: results/%.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=$< --output_file=$@

$(REPORT): $(PNG_FILES) report/count_report.qmd
	quarto render report/count_report.qmd

clean:
	rm -f $(DAT_FILES)
	rm -f $(PNG_FILES)
	rm -f $(REPORT)

.PHONY: all clean
.PRECIOUS: $(DAT_FILES)
