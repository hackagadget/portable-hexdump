# portable-hexdump

A portable POSIX-compliant Bourne shell hex dumper.

## Description

`portable-hexdump` reads data from standard input and displays it in a canonical hex+ASCII format. It is specifically designed for restricted environments where utilities like `od` or `xxd` are missing, such as minimal rescue shells or recovery environments.

### Features

- **POSIX-Compliant:** Uses only standard utilities (`sed`, `tr`, `dd`, `printf`).
- **Customizable Output:** Adjust width, skip bytes, or limit the number of bytes read.
- **Explicit Color Support:** Includes ANSI color output with "light" and "dark" themes (must be explicitly enabled).
- **Zero Dependencies:** Works on any POSIX-compliant shell (sh, dash, bash, zsh, ksh).

## Installation

```bash
# Clone the repository
git clone https://github.com/hackagadget/portable-hexdump.git
cd portable-hexdump

# Install to /usr/local/bin (requires sudo)
sudo make install
```

## Usage

```bash
portable-hexdump [-C] [-h | --help] [--man] [--version]
                 [-w width] [-s offset] [-n length]
                 [--color[=light|dark]]
```

### Options

- `-C`: Canonical hex+ASCII display (default; for compatibility).
- `-w width`: Number of bytes per line (default: 16).
- `-s offset`: Bytes to skip (default: 0).
- `-n length`: Bytes to read (default: EOF).
- `--version`: Display version information and exit.
- `--color[=theme]`: Enable ANSI color output. Theme may be 'dark' (default) or 'light'.

## Requirements

This script requires the following standard POSIX utilities:
- `sed`
- `tr`
- `dd`
- `printf`

## License

This project is licensed under the MIT License - see the script header for details.
Copyright (c) 2024-2026 Stephen J. Kiernan
