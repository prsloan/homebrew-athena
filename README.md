# Homebrew tap for Athena Patch

Installs [Athena Patch](https://github.com/prsloan/AthenaPatchProject), a patching interface and macOS client for Windows games on Apple Silicon.

Athena Patch needs an Apple Silicon Mac on macOS 14 or newer, CrossOver, and NotProton 1.3.0 or newer.

## The app

```bash
brew install --cask prsloan/athena/athena-patch-client
```

## The command-line tool only

```bash
brew install prsloan/athena/athena-patch
```

The app already contains the command-line tool for its own use. Install the formula only if you want `athena-patch` in your terminal.

## Updating

```bash
brew upgrade
```

The formula and cask in this repository are generated from the templates in the main repository for each release. Please open issues and pull requests there.
