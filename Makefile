
.PHONY: cqfd
cqfd:
	@# @./scripts/cqfd init > /dev/null
	@./scripts/cqfd run make tests

TESTS_INIT = tests/minimal_init.lua
TESTS_DIR = tests/

.PHONY: test tests
test tests:
	@cog check --from-latest-tag
	@time nvim \
		--headless \
		--noplugin \
		-u $(TESTS_INIT) \
		-c "PlenaryBustedDirectory $(TESTS_DIR) { minimal_init = '$(TESTS_INIT)' }"


INSTALL_DIR ?= $(HOME)/.local/share/nvim/site/pack/core/opt/yocto.nvim

.PHONY: install-dev
install-dev:
	rm -rf $(INSTALL_DIR)
	cp -r . $(INSTALL_DIR)
