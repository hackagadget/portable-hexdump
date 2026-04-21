# GNUmakefile for portable-hexdump

PREFIX ?= /usr/local
BINDIR = $(PREFIX)/bin
MANDIR = $(PREFIX)/share/man/man1

INSTALL = install
INSTALL_PROGRAM = $(INSTALL) -m 755
INSTALL_DATA = $(INSTALL) -m 644

BUILDFILES = BSDmakefile GNUmakefile dev.ps1
DOCFILES = CHANGELOG.md CONTRIBUTING.md LICENSE README.md SECURITY.md
DOCKERFILES = Dockerfile.test compose.yml
GITFILES = .gitignore
GITHUBFILES = \
	.github/dependabot.yml \
	.github/workflows/ci.yml .github/workflows/lint.yml .github/workflows/release.yml 
MANFILES = portable-hexdump.1
SCRIPTFILES = portable-hexdump
TESTFILES = tests/test.sh

DISTFILES = \
	$(BUILDFILES) \
	$(DOCFILES) \
	$(DOCKERFILES) \
	$(GITFILES) \
	$(GITHUBFILES) \
	$(MANFILES) \
	$(SCRIPTFILES) \
	$(TESTFILES)

.PHONY: all install uninstall clean test test-ci dist

all:
	@echo "Nothing to build. Use 'make install' to install."

test:
	sh $(TESTFILES)

test-ci:
	act push --container-architecture linux/amd64 -P ubuntu-latest=catthehacker/ubuntu:act-latest --pull=false

dist:
	VERSION=$$(grep "^VERSION=" $(SCRIPTFILES) | cut -d'"' -f2); \
	tar -czf portable-hexdump-$$VERSION.tar.gz $(DISTFILES)

install:
	mkdir -p $(DESTDIR)$(BINDIR)
	mkdir -p $(DESTDIR)$(MANDIR)
	$(INSTALL_PROGRAM) $(SCRIPTFILES) $(DESTDIR)$(BINDIR)/$(SCRIPTFILES)
	$(INSTALL_DATA) $(MANFILES) $(DESTDIR)$(MANDIR)/$(MANFILES)

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/$(SCRIPTFILES)
	rm -f $(DESTDIR)$(MANDIR)/$(MANFILES)

clean:
	@echo "Nothing to clean."
