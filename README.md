# Orellius Homebrew Tap

Homebrew tap for native macOS apps and Apple Silicon Rust MCP servers by [Orellius](https://github.com/Orellius).

## Install

```sh
brew tap orellius/tap

# Native macOS app (macOS 15+)
brew install --cask orellius/tap/mixbar

# Apple Silicon MCP servers & CLI tools
brew install orellius/tap/axle
brew install orellius/tap/tabwire
brew install orellius/tap/kly
```

## Packages

| Package | Type | License | Description |
| --- | --- | --- | --- |
| [`mixbar`](https://github.com/Orellius/mixbar) | Cask | `AGPL-3.0` | Per-app volume mixer, output router, RBJ Bass Boost, and peak limiter using CoreAudio Process Taps |
| [`axle`](https://github.com/Orellius/axle) | Formula | `AGPL-3.0` | Accessibility-first macOS GUI automation daemon and 7-tool MCP server |
| [`tabwire`](https://github.com/Orellius/tabwire) | Formula | `Apache-2.0` | Cross-browser Rust MCP server and CLI for Chrome, Brave, Firefox, and Zen |
| [`kly`](https://github.com/Orellius/kly) | Formula | `AGPL-3.0` | Single-binary macOS CLI toolbox and 3-tool MCP server with FSEvents cache |
