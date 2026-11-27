# Project-specific make settings and targets (the repo owns this file).
# The Makefile (managed by the template) includes it first, so any
# *_CMD set here replaces the default for KIND=vscode; set it empty
# to mark a target as not applicable. Extra targets: add "## help".

# The grammar includes Python's (source.python), which VS Code ships.
# The tests need it too: the same file, from the VS Code release it
# was checked against (1.146.0), pinned by its sha256, out of git.
VSCODE_COMMIT := 69047191fc427f2f92828279aae1d90d8eeda7ab
PYTHON_GRAMMAR := tests/grammars/MagicPython.tmLanguage.json
PYTHON_GRAMMAR_SHA256 := ca981430eb3df004f4955bb7cba51ad06c4d8408d168c81eec7059d7d9aec5c8
SETUP_CMD := npm ci && $(MAKE) --no-print-directory vendor
TEST_CMD := $(MAKE) --no-print-directory vendor && \
            npx --no-install vscode-tmgrammar-test \
            -g $(PYTHON_GRAMMAR) 'tests/*.er2'

.PHONY: vendor
vendor: ## Download Python's grammar for the tests (pinned, sha256)
	@mkdir -p $(dir $(PYTHON_GRAMMAR))
	@[ -f $(PYTHON_GRAMMAR) ] || curl -fsSL -o $(PYTHON_GRAMMAR) \
		"https://raw.githubusercontent.com/microsoft/vscode/$(VSCODE_COMMIT)/extensions/python/syntaxes/MagicPython.tmLanguage.json"
	@echo "$(PYTHON_GRAMMAR_SHA256)  $(PYTHON_GRAMMAR)" | sha256sum -c --quiet
