# Two independent build paths in one repo, deliberately kept from colliding:
#
#   make                  builds the Internet-Draft, via martinthomson/i-d-template
#   make registry-check   validates data/constellations/*.yaml (what CI runs)
#   make registry-site    validates and builds public/
#   make registry-serve   builds and serves the page on :8000
#
# The draft targets come from lib/main.mk, which i-d-template provides and
# which defines its own `check::`, `clean::` and friends. Registry targets are
# therefore prefixed rather than named `check`/`clean`, or make refuses to run
# with "target file has both : and :: entries".
#
# lib/ is fetched on first use, inside a git checkout (or with `make setup`).
export UPLOAD_EMAIL ?= juan.fraire@inria.fr

# lib/ghpages.mk deletes any top-level directory on gh-pages that is not
# also a branch name once it is GHPAGES_BRANCH_TTL days old, and registry/
# qualifies. Opt out rather than relying on the site being rebuilt often.
export GHPAGES_BRANCH_TTL := 36500

LIBDIR := lib
-include $(LIBDIR)/main.mk

# lib/deps.mk points BUNDLE_PATH at lib/.gems relative to the repo root, and
# warns that it does so. Bundler resolves a relative BUNDLE_PATH against the
# Gemfile's own directory, which is lib/, so it looks in lib/lib/.gems, finds
# nothing, and every kramdown-rfc run dies on a missing gem. An absolute path
# is unambiguous wherever it is read from.
BUNDLE_PATH := $(CURDIR)/$(LIBDIR)/.gems

# Fetch lib/ when it is missing. `make` remakes an included file that has a
# rule, so this also runs on its own in a fresh checkout. The "Update Editor's
# Copy" workflow depends on that: without this rule it stops at "No rule to
# make target 'all'".
$(LIBDIR)/main.mk:
ifneq (,$(shell grep "path *= *$(LIBDIR)" .gitmodules 2>/dev/null))
	git submodule sync
	git submodule update --init
else
ifneq (,$(wildcard $(ID_TEMPLATE_HOME)))
	ln -s "$(ID_TEMPLATE_HOME)" $(LIBDIR)
else
	git clone -q --depth 10 -b main \
	    https://github.com/martinthomson/i-d-template $(LIBDIR)
endif
endif

# To refresh the template: rm -rf lib && make setup
.PHONY: setup
setup: $(LIBDIR)/main.mk

# ---------------------------------------------------------------- registry --
# Not named VENV/PY: lib/venv.mk uses both for the draft toolchain's own
# virtualenv, and make variables are global no matter where they are assigned.
# Overriding them here left `make` building the draft with `.venv/python`,
# which does not exist, and defining a second recipe for the `.venv` target.
RVENV := .venv
RPY   := $(RVENV)/bin/python

$(RVENV):
	python3 -m venv $(RVENV)
	$(RVENV)/bin/pip install --quiet --upgrade pip pyyaml

.PHONY: fmt fmt-wrap fmt-check registry-check registry-site registry-serve registry-analyse registry-clean

# Lay the draft out one sentence per line. Idempotent, so it is safe after
# every edit or from a hook. One sentence per line keeps review diffs to the
# sentences that actually changed.
#   make fmt                       the draft
#   make fmt FILES="README.md"     something else (still sentence-per-line)
#   make fmt-wrap FILES="README.md"  fixed-width instead
#   make fmt-check                 exit 1 if a reflow is needed
FILES ?=
fmt:
	python3 scripts/reflow.py --sentences $(FILES)

fmt-wrap:
	python3 scripts/reflow.py $(FILES)

fmt-check:
	python3 scripts/reflow.py --sentences --check $(FILES)

registry-check: $(RVENV)
	$(RPY) scripts/build_site.py --check

registry-site: $(RVENV)
	$(RPY) scripts/build_site.py

registry-serve: registry-site
	cd public && python3 -m http.server 8000

registry-analyse: $(RVENV)
	$(RPY) scripts/analyse.py

registry-clean:
	rm -rf public $(RVENV)
