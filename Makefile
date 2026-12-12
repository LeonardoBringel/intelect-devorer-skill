SRC  := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
DEST ?= $(HOME)/.claude/skills/intelect-devorer-skill

EXCLUDES := --exclude=Makefile --exclude=.claude/ --exclude=.git/ --exclude=.DS_Store --exclude=README.md

.PHONY: install
install:
	mkdir -p "$(DEST)"
	rsync -a --delete $(EXCLUDES) "$(SRC)" "$(DEST)/"
	@echo "Skill installed at $(DEST)"
