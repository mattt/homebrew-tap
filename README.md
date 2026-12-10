# Homebrew Tap

Install by fully-qualified name to trust only the formula or cask you need
and avoid Homebrew's untrusted-tap warning:

```console
brew install mattt/tap/emcee
brew install mattt/tap/jishuken
brew install mattt/tap/mdexclude
brew install mattt/tap/olleh
brew install mattt/tap/plonge
brew install mattt/tap/preowned
brew install mattt/tap/things
brew install --cask mattt/tap/companion
brew install --cask mattt/tap/imcp
brew install --cask mattt/tap/repossess
```

If you've already tapped and install by short name, trust the formula or cask once:

```console
brew trust --formula mattt/tap/emcee
brew trust --cask mattt/tap/companion
```

## Formulas

- **[emcee](https://github.com/mattt/emcee)** - MCP generator for OpenAPIs 🫳🎤💥
- **[jishuken](https://github.com/mattt/jishuken)** - Self-verifying memory for agents; installs the `ken` command
- **[mdexclude](https://github.com/mattt/mdexclude)** - Exclude folders from Spotlight indexing on macOS
- **[olleh](https://github.com/mattt/olleh)** - Ollama-compatible CLI for Apple's Foundation Models
- **[plonge](https://github.com/mattt/plonge)** - Find and delete the caches that developer tools leave on disk
- **[preowned](https://github.com/mattt/preowned)** - OpenAI-compatible API for the models built into macOS
- **[things](https://github.com/mattt/things-cli)** - CLI and MCP server for Things 3

## Casks

- **[companion](https://github.com/mattt/Companion)** - Your neighborhood friendly MCP utility for macOS, iOS, and visionOS
- **[imcp](https://github.com/mattt/iMCP)** - A macOS app that provides an MCP server to your Messages, Contacts, Reminders and more
- **[repossess](https://github.com/mattt/rePossess)** - Menu bar app that connects a reMarkable tablet to MCP clients; installs the `repossess` command

## rePossess releases

rePossess needs an Apple silicon Mac with macOS 27 or later.
The **Update repossess** workflow checks hourly for the latest stable release.
It waits for `rePossess-VERSION.zip` and its `.sha256` file, verifies the download,
then updates the cask's version and checksum.

## Jishuken releases

Jishuken installs precompiled `ken` binaries for macOS 11 or later (Apple
Silicon and Intel) and Linux (ARM64 and x86-64). Rust is not required.

The **Update jishuken** workflow checks hourly for the latest stable release.
It waits for all four archives and `SHA256SUMS`, verifies each download, then
installs and tests the formula before committing the update. Run the workflow
manually to update immediately. No cross-repository token is needed.

## Things releases

The things formula installs precompiled `things` binaries for macOS 12 or later
(Apple Silicon and Intel).

The **Update things** workflow checks hourly for the latest stable release.
It waits for both archives and the checksum file, verifies each download, then
installs and tests the formula before committing the update. Run the workflow
manually to update immediately. No cross-repository token is needed.

## Preowned releases

The preowned formula installs a precompiled `preowned` binary for macOS 26 or
later on Apple Silicon. Xcode is not required.

The **Update preowned** workflow checks hourly for the latest stable release.
It waits for the archive and the checksum file, verifies the download, then
installs and tests the formula before committing the update. Run the workflow
manually to update immediately. No cross-repository token is needed.
