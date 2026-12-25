<div align="center">

# 🍺 Homebrew Tap

**Native tools and desktop apps, one command away.**

[![CI](https://github.com/JuanFontes/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/JuanFontes/homebrew-tap/actions/workflows/ci.yml) [![Curlimp updates](https://github.com/JuanFontes/homebrew-tap/actions/workflows/update.yml/badge.svg)](https://github.com/JuanFontes/homebrew-tap/actions/workflows/update.yml) [![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

[Packages](#packages) · [Install](#install) · [Shell completion](#shell-completion) · [Report an issue](https://github.com/JuanFontes/homebrew-tap/issues)

</div>

## Packages

| Package | What it does | macOS | Linux |
| --- | --- | --- | --- |
| [**Curlimp**](https://juanfontes.github.io/curlimp/) | HTTP client with browser profiles and response exports | 13+, Apple Silicon¹ | ARM64, x86_64 |
| [**dutop**](https://github.com/JuanFontes/dutop) | Ranked folders, files, and complete disk usage | 13+, Apple Silicon & Intel | ARM64, x86_64 |
| [**One-Time Secret Share**](https://juanfontes.github.io/one-time-secret-share/#homebrew) | Self-hosted Rust server for expiring, single-use links | Apple Silicon | ARM64, x86_64 |
| [**Alumia**](https://github.com/alumia-brasil/alumia-br) | Desktop IDE for learning programming in Brazilian Portuguese | 14+, Apple Silicon & Intel² | — |

Packages use prebuilt releases verified with SHA-256. No build toolchain required.
This is a project-maintained tap, separate from `homebrew/core`.

¹ Curlimp's macOS package is experimental, ad-hoc signed, and not notarized.

² Alumia installs the **0.1.0 desktop IDE**. It is ad-hoc signed and not notarized;
Gatekeeper may block opening it. See the [installation guide](https://github.com/alumia-brasil/alumia-br/blob/main/docs/instalacao.md).
Official downloads and CLI previews live in [Alumia's releases](https://github.com/alumia-brasil/alumia-br/releases).

## Install

With [Homebrew](https://brew.sh/) installed, choose a package:

```sh
brew install juanfontes/tap/curlimp
brew install juanfontes/tap/dutop
brew install juanfontes/tap/secret-share
brew install --cask juanfontes/tap/alumia
```

These commands add the tap automatically. Try the command-line tools:

```sh
curlimp firefox147 -sS -I https://httpbin.org/status/200
dutop --top 4 ~/Downloads
```

### One-Time Secret Share

Start the [`secret-share` executable](Formula/secret-share.rb) from any working directory with a fixed location for the database and key.

```sh
secret-share serve --port 5050 --data-dir "$HOME/.secret-share"
```

Open [127.0.0.1:5050](http://127.0.0.1:5050) on this computer. Check the running server from another terminal with `secret-share check --port 5050`. Press Ctrl+C in the first terminal to stop. Keep the data directory private and reuse it after upgrades. Uninstalling the formula leaves that directory in place. See the [HTTPS guide](https://github.com/JuanFontes/one-time-secret-share/blob/main/docs/guide.md#optional-https-access) for links that work across devices.

To diagnose a running installation, use a second terminal with the same settings. A local-only warning is expected for the command above.

```sh
secret-share doctor --port 5050 --data-dir "$HOME/.secret-share"
```

To upgrade to [2.3.2](https://github.com/JuanFontes/one-time-secret-share/releases/tag/v2.3.2), stop the server, run `brew update && brew upgrade secret-share` and restart with the same data directory. Run `secret-share check --port 5050` again. Use the matching executable for servers through 2.0.2, which lack the readiness header.

The [Docker Compose download](https://github.com/JuanFontes/one-time-secret-share/blob/v2.3.2/docs/guide.md#docker-compose) uses a separate volume. Keep using your Homebrew data directory for any pending links.

## Shell completion

Curlimp includes Zsh profile completion. If your shell already loads Homebrew
completions, open a new terminal tab or activate it in the current session:

```zsh
source <(curlimp --completions zsh)
zstyle ':completion:*:curlimp:*' menu yes select
```

This requires `compinit`. Save the optional `zstyle` line in `~/.zshrc` to keep
the selection menu. See the [completion guide](https://juanfontes.github.io/curlimp/docs/completion/) for shell setup.

## Update or remove

Use the commands for the package you installed:

| Package | Update | Remove |
| --- | --- | --- |
| Curlimp | `brew upgrade curlimp` | `brew uninstall curlimp` |
| dutop | `brew upgrade dutop` | `brew uninstall dutop` |
| One-Time Secret Share | `brew upgrade secret-share` | `brew uninstall secret-share` |
| Alumia | `brew upgrade --cask alumia` | `brew uninstall --cask alumia` |

Run `brew update` first to refresh package definitions. After removing all packages
from this tap, remove the tap with `brew untap juanfontes/tap`.
If an older manual installation still runs, use `type -a curlimp` or `type -a dutop`
to check which executable your shell finds first.

<details>
<summary><strong>For maintainers</strong></summary>

The [Curlimp updater](.github/workflows/update.yml) checks stable upstream releases
hourly, verifies asset sizes and hashes against GitHub digests and `SHA256SUMS`,
and tests the candidate on native macOS ARM64 and Linux ARM64/x86_64 runners before
publishing. Schedules may be delayed or disabled after inactivity; run it manually
with `verify_current` to validate the current release without changing versions.

Dutop, One-Time Secret Share and Alumia updates are reviewed separately. Alumia requires a validated
macOS app archive; a CLI preview cannot replace the desktop cask.
Dependabot proposes Action and lint-tool updates for review.

- [Quality checks](.github/workflows/quality.yml): Python lint, formatting, release policy tests, and workflow validation.
- [Curlimp package checks](tests/package.sh): install, HTTP/HTTPS, Zsh completion, and uninstall on three architectures.
- [dutop package checks](tests/dutop-package.sh): install, usage, and uninstall on four platform/architecture combinations.
- [One-Time Secret Share checks](tests/secret-share-package.sh) cover installation, startup, readiness and data retention after uninstall on macOS ARM64 and Linux ARM64/x86_64.

Package test scripts install and uninstall software. Run them on disposable CI runners.

</details>

## License

Tap code is [MIT-licensed](LICENSE). Installed packages retain their own licenses
and notices. Curlimp includes them under `libexec`; dutop uses `share/dutop/licenses`.
One-Time Secret Share installs its notices under `share/secret-share`.
