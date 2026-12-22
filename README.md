# homebrew-tap

🍺 homebrew tap for my dark tools. May the brew be with you, hmmmm.

```bash
brew install youhide/tap/<formula>          # command-line tools
brew install --cask youhide/tap/<cask>      # macOS apps
```

## Available

| Name | Kind | Install | Description |
|---|---|---|---|
| **chainchaos** | CLI | `brew install youhide/tap/chainchaos` | Blockchain-aware JSON-RPC chaos testing proxy for EVM applications |
| **hidecore** | macOS app | `brew install --cask youhide/tap/hidecore` | Native, fast Docker engine and Linux machines |
| **hidedot** | CLI | `brew install youhide/tap/hidedot` | A dotfiles manager written in Go |
| **hidegit** | macOS app | `brew install --cask youhide/tap/hidegit` | Simple, native Git client with a commit graph and pull request alerts |
| **hidepass** | CLI | `brew install youhide/tap/hidepass` | Pass-compatible password manager: same store, same gpg keys, more features |
| **hideterm** | macOS app | `brew install --cask youhide/tap/hideterm` | Fast, iTerm2-style terminal written in Rust and drawn on the GPU |
| **hidetop** | CLI | `brew install youhide/tap/hidetop` | A modern terminal-based system monitor written in Go, offering real-time CPU, memory, Apple Silicon GPU metrics, energy impact, and an interactive process list. |
| **oxinit** | Linux only | `brew install youhide/tap/oxinit` | Service manager and PID 1 for Linux |

Formulas and casks are regenerated from each project's latest GitHub release by
[`scripts/update.py`](scripts/update.py), every six hours and on every change to
[`projects.toml`](projects.toml). Do not edit `Formula/` or `Casks/` by hand.
