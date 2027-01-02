.DEFAULT_GOAL := check

SHELL := /bin/bash -euo pipefail

.PHONY: check
check:
	bun fmt --check
	lefthook validate
	actionlint

.PHONY: check-fix
check-fix:
	bun fmt
	$(MAKE) check
