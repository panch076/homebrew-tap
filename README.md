# Homebrew tap

Homebrew casks for my apps.

## Lyrical

Synced lyrics for what's playing, in a floating window or full screen. macOS 14 Sonoma or later.

```sh
brew install --cask panch076/tap/lyrical
```

Update with `brew upgrade --cask lyrical`. Uninstall with `brew uninstall --cask lyrical`, or add `--zap` to remove its settings too.

Lyrical isn't notarized, so the cask removes the quarantine flag after installing; otherwise macOS would refuse to open it. Source and releases: [panch076/Lyrical](https://github.com/panch076/Lyrical).
