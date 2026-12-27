CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5040-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5040 demo
grafico:
	./bin/ara5040 grafico assets/grafico.svg
serve:
	./bin/ara5040 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5040 demo
	./bin/ara5040 grafico /tmp/ara5040-grafico.svg
	diff assets/grafico.svg /tmp/ara5040-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5040-bin
clean:
	rm -f bin/ara5040-bin
