# Contributing to portable-hexdump

Thank you for your interest in contributing! This project aims to provide a reliable, portable hex dumper for restricted POSIX environments.

## Core Mandates

To maintain the project's utility in recovery and minimal environments, all contributions must adhere to the following rules:

1.  **Strict POSIX Compliance:** No Bash-isms, Zsh-isms, or GNU-specific extensions. The script must remain compatible with `/bin/sh` on any POSIX-compliant system.
2.  **Minimal Dependencies:** Rely only on standard POSIX utilities (`sed`, `tr`, `dd`, `printf`). Do not add dependencies on non-standard tools.
3.  **Portability:** Test your changes against multiple shells (e.g., `dash`, `bash`, `zsh`, `ksh`) to ensure consistent behavior.

## How to Contribute

1.  **Report Bugs:** Use the GitHub issue tracker to report any bugs or unexpected behavior.
2.  **Propose Features:** Open an issue to discuss new features before implementing them.
3.  **Submit Pull Requests:**
    *   Create a new branch for your changes.
    *   Ensure your code passes ShellCheck (see below).
    *   Maintain the existing coding style and internal documentation.
    *   Update the manpage (`portable-hexdump.1`) if you add or change functionality.

## Linting and Verification

We use ShellCheck to verify POSIX compliance. You can run it locally:

```bash
shellcheck -s sh portable-hexdump
```

Your PR will automatically be scanned by GitHub Actions using the same tool.
