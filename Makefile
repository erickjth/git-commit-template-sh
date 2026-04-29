PREFIX ?= /usr/local
BINDIR  = $(DESTDIR)$(PREFIX)/bin
SCRIPT  = git-edit-commit-template

.PHONY: install uninstall

install:
	install -d $(BINDIR)
	install -m 0755 bin/$(SCRIPT) $(BINDIR)/$(SCRIPT)
	@echo "Installed $(BINDIR)/$(SCRIPT)"

uninstall:
	rm -f $(BINDIR)/$(SCRIPT)
	@echo "Removed $(BINDIR)/$(SCRIPT)"
