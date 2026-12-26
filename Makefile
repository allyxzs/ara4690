CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4690-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4690 demo
grafico:
	./bin/ara4690 grafico assets/grafico.svg
serve:
	./bin/ara4690 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4690 demo
	./bin/ara4690 grafico /tmp/ara4690-grafico.svg
	diff assets/grafico.svg /tmp/ara4690-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4690-bin
clean:
	rm -f bin/ara4690-bin
