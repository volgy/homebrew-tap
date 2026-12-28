# volgy/tap

[Homebrew](https://brew.sh/) formulae and casks for projects by [@volgy](https://github.com/volgy).

## Packages

Use the install command for the package you want. Homebrew adds the tap automatically.

| Package | Description | Requirements | Install |
| --- | --- | --- | --- |
| [Sigmund](https://github.com/volgy/sigmund) | I/Q signal viewer and `sigmund-server` | Apple Silicon, macOS 15+ | `brew install --cask volgy/tap/sigmund` |

## Using the tap

To add the tap and inspect it before installing anything, run

```sh
brew tap volgy/tap
brew tap-info volgy/tap
```

Replace `<name>` with a package name from the table.

| Action | Formula | Cask |
| --- | --- | --- |
| Show details | `brew info --formula volgy/tap/<name>` | `brew info --cask volgy/tap/<name>` |
| Install | `brew install --formula volgy/tap/<name>` | `brew install --cask volgy/tap/<name>` |
| Upgrade | `brew upgrade --formula <name>` | `brew upgrade --cask <name>` |
