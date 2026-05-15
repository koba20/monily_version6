FLUTTER := $(shell which flutter)
FLUTTER_BIN_DIR := $(dir $(FLUTTER))
DART := $(FLUTTER_BIN_DIR)dart

.PHONY: analyze
analyze:
	$(FLUTTER) analyze

.PHONY: test
test:
	$(FLUTTER) test

.PHONY: get
get:
	$(FLUTTER) pub get

.PHONY: codegen
codegen: generate format

.PHONY: localize
localize: generate-localization-files format

.PHONY: generate
generate:
	${DART} run build_runner build --delete-conflicting-outputs

.PHONY: generate-localization-files
generate-localization-files:
	$(FLUTTER) gen-l10n

.PHONY: format
format:
	${DART} format --page-width 120 lib test

.PHONY: clean
clean:
	$(FLUTTER) clean && $(FLUTTER) pub get
