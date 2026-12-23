# Kopermail Homebrew tap

Homebrew packages for [Kopermail](https://github.com/bschelst/kopermail) on macOS (Apple silicon, macOS 14 or newer).

```bash
brew tap bschelst/tap
brew install --cask kopermail     # the app
brew install kopermail-tui        # the terminal version
brew install kopermail-gateway    # the gateway
```

Updates come with `brew upgrade`.

Kopermail is not notarized yet. On the first start macOS blocks the app: open System Settings > Privacy & Security and click "Open Anyway".
