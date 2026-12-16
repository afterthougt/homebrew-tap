# afterthougt/homebrew-tap

Official Homebrew tap for macOS apps by [afterthougt](https://github.com/afterthougt).

## Available Casks

| Cask | Description |
| --- | --- |
| [`plugby`](https://github.com/afterthougt/PlugBy) | Know when to plug in — time until your MacBook hits 20/10/5%, right in the menu bar. |

## Install

```bash
brew install --cask --no-quarantine afterthougt/tap/plugby
```

Or tap first and install:

```bash
brew tap afterthougt/tap
brew install --cask --no-quarantine plugby
```

> **Note:** Release builds of PlugBy are currently ad-hoc signed (not notarized). Passing `--no-quarantine` prevents macOS Gatekeeper from blocking the app on first launch. If you installed without `--no-quarantine`, you can clear the quarantine attribute with:
>
> ```bash
> xattr -dr com.apple.quarantine /Applications/PlugBy.app
> ```

## Upgrade & Uninstall

```bash
brew upgrade --cask --no-quarantine afterthougt/tap/plugby
brew uninstall --cask plugby
# Also remove preferences:
brew uninstall --cask --zap plugby
```
