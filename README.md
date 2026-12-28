# Homebrew Tap for Pyrus

Official Homebrew tap for [Pyrus](https://github.com/Insight4Core/markdown_reader) — a local-first Markdown reader & AI `plan.md` review workbench (Tauri 2 + Rust + Svelte 5).

## Install (macOS Apple Silicon)

```bash
brew install --cask insight4core/tap/pyrus
```

> **Note on unsigned builds:** Pyrus macOS builds are not yet notarized with Apple. If macOS Gatekeeper blocks the first launch, run:
>
> ```bash
> xattr -cr /Applications/Pyrus.app
> ```

## Upgrade / Uninstall

```bash
brew upgrade --cask insight4core/tap/pyrus
brew uninstall --cask pyrus
```
