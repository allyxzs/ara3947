CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3947-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3947 demo
grafico:
	./bin/ara3947 grafico assets/grafico.svg
serve:
	./bin/ara3947 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3947 demo
	./bin/ara3947 grafico /tmp/ara3947-grafico.svg
	diff assets/grafico.svg /tmp/ara3947-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3947-bin
clean:
	rm -f bin/ara3947-bin
