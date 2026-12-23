# Kopermail Homebrew tap

Homebrew packages for [Kopermail](https://github.com/bschelst/kopermail) on macOS 14 or newer, Apple silicon only.

```bash
brew tap bschelst/tap
brew trust bschelst/tap           # newer Homebrew asks this once for a third-party tap
brew install --cask kopermail     # the app
brew install kopermail-tui        # the terminal version
brew install kopermail-gateway    # the gateway
```

While this tap is still private, tap it over SSH instead:

```bash
brew tap bschelst/tap git@github.com:bschelst/homebrew-tap.git
```

Update with `brew upgrade`. The update notice inside the app only links to the release page, it does not install anything.

Kopermail is not notarized yet. On the first start macOS blocks the app: open System Settings > Privacy & Security and click "Open Anyway". You only need to do this once.

`brew uninstall --zap --cask kopermail` also removes the mail cache and settings that kopermail-tui uses, because both share one data folder.

There are no Intel builds. On an Intel Mac you can build it yourself with `MACOS_TARGET=x86_64-apple-darwin scripts/build-macos.sh` from the Kopermail repo.
