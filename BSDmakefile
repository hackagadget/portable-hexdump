# BSDmakefile for portable-hexdump

BUILDFILES=	BSDmakefile GNUmakefile dev.ps1
DOCFILES=	CHANGELOG.md CONTRIBUTING.md LICENSE README.md SECURITY.md
DOCKERFILES=	Dockerfile.test compose.yml
GITFILES=	.gitignore
GITHUBFILES=	.github/dependabot.yml \
		.github/workflows/ci.yml .github/workflows/lint.yml \
		.github/workflows/release.yml
MAN=		portable-hexdump.1
SCRIPTS=	portable-hexdump
TESTFILE=	tests/test.sh

DISTFILES= \
	${BUILDFILES} \
	${DOCFILES} \
	${DOCKERFILES} \
	${GITFILES} \
	${GITHUBFILES} \
	${MAN} \
	${SCRIPTS} \
	${TESTFILE}

test:
	sh ${TESTFILE}

test-ci:
	act push --container-architecture linux/amd64 -P ubuntu-latest=catthehacker/ubuntu:act-latest --pull=false

dist:
	VERSION=$$(grep "^VERSION=" ${SCRIPTS} | cut -d'"' -f2); \
	tar -czf portable-hexdump-$$VERSION.tar.gz ${DISTFILES}

.include <bsd.prog.mk>
