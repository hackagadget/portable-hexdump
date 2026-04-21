# PowerShell helper script for development tasks
#
# Usage: .\dev.ps1 <command>
# Commands:
#   test         Run tests via Docker (Alpine)
#   test-ci      Run GitHub Actions locally using 'act'
#   dist         Build a source tarball
#   clean        Remove Docker images and local artifacts

param (
    [string]$Command = "test"
)

switch ($Command) {
    "test" {
        Write-Host "--- Running tests in Docker (Alpine) ---" -ForegroundColor Cyan
        $env:COMPOSE_MENU = "0"
        docker compose run --build --rm test
        $exitCode = $LASTEXITCODE
        exit $exitCode
    }
    "test-ci" {
        Write-Host "--- Running GitHub Actions locally (act) ---" -ForegroundColor Cyan
        act push --container-architecture linux/amd64 -P ubuntu-latest=catthehacker/ubuntu:act-latest --pull=false
    }
    "dist" {
        Write-Host "--- Building source tarball ---" -ForegroundColor Cyan
        $version = (Get-Content portable-hexdump | Select-String '^VERSION="([^"]+)"').Matches.Groups[1].Value
        $tarName = "portable-hexdump-$version.tar.gz"
        $files = @(
            ".github/dependabot.yml", ".github/workflows/ci.yml",
            ".github/workflows/lint.yml", ".github/workflows/release.yml",
            ".gitignore", "BSDmakefile", "CHANGELOG.md", "CONTRIBUTING.md",
            "Dockerfile.test", "GNUmakefile", "LICENSE", "README.md",
            "SECURITY.md", "compose.yml", "dev.ps1", "portable-hexdump",
            "portable-hexdump.1", "tests/test.sh"
        )
        tar -czf $tarName $files
        Write-Host "Created $tarName" -ForegroundColor Green
    }
    "clean" {
        Write-Host "--- Cleaning Docker and local artifacts ---" -ForegroundColor Cyan
        docker compose down --rmi local --volumes --remove-orphans
        Write-Host "Done."
    }
    default {
        Write-Host "Unrecognized command: $Command" -ForegroundColor Red
        Write-Host "Usage: .\dev.ps1 [test|clean|dist|test-ci]"
        exit 1
    }
}
