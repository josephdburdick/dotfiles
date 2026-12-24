.PHONY: setup install update purge system doctor

.DEFAULT_GOAL := setup

DOT_SCRIPTS = ./scripts/.dotscripts

# Override platform detection, e.g. `make setup OS=linux`
ifdef OS
export DOTFILES_OS := $(OS)
endif
STOW = $(shell command -v stow 2> /dev/null)

check_stow:
ifndef STOW
	$(error No 'stow' in $$PATH, consider installing GNU stow from https://github.com/aspiers/stow)
endif

setup: check_stow
	@echo "~>> [[ DOTFILES ]] <<~"
	@echo
	@bash -c $(DOT_SCRIPTS)/setup
	@bash -c $(DOT_SCRIPTS)/install
	@bash -c $(DOT_SCRIPTS)/post_setup

install: check_stow
	@echo "~>> [[ Installing ]] <<~"
	@echo
	@bash -c $(DOT_SCRIPTS)/install

update: check_stow
	@echo "~>> [[ Updating ]] <<~"
	@echo
	@bash -c $(DOT_SCRIPTS)/update
	@bash -c $(DOT_SCRIPTS)/install

system:
	@echo "~>> [[ System config (sudo) ]] <<~"
	@echo
	@bash -c $(DOT_SCRIPTS)/system

doctor:
	@echo "~>> [[ Doctor ]] <<~"
	@echo
	@bash -c $(DOT_SCRIPTS)/doctor

purge: check_stow
	@echo "~>> [[ Purging ]] <<~"
	@echo
	@bash -c $(DOT_SCRIPTS)/purge
