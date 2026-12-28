# Homebrew tap

## Sigmund

[Sigmund](https://github.com/volgy/sigmund) is a viewer for recorded complex I/Q signals. The cask requires Apple Silicon and macOS 15 or later.

```sh
brew install --cask volgy/tap/sigmund
```

Open **Sigmund** from Applications or run `sigmund-server --help` in a terminal. The server is available on your path and starts only when you run it.

Quit Sigmund before upgrading. If you installed with Homebrew, use Homebrew for updates.

```sh
brew upgrade --cask sigmund
```

The cask uses the signed, notarized disk image from [Sigmund releases](https://github.com/volgy/sigmund/releases). Sigmund is licensed under [GPL-3.0-only](https://github.com/volgy/sigmund/blob/main/LICENSE).
