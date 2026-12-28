# volgy/tap

[Homebrew](https://brew.sh/) formulae and casks for projects by [@volgy](https://github.com/volgy).

## Packages

| Package | Description | Requirements | Install |
| --- | --- | --- | --- |
| [Sigmund](https://github.com/volgy/sigmund) | I/Q signal viewer and `sigmund-server` | Apple Silicon, macOS 15+ | `brew install --cask volgy/tap/sigmund` |

## Using the tap

The install command in the table adds the tap automatically. To browse the available packages first, run

```sh
brew tap volgy/tap
brew tap-info volgy/tap
```

Use the package name shown in the install command to check for updates, upgrade, or uninstall. For example, the following commands manage the Sigmund cask.

```sh
brew info --cask volgy/tap/sigmund
brew upgrade --cask sigmund
brew uninstall --cask sigmund
```
