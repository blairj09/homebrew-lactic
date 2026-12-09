# Homebrew tap for Lactic

[Lactic](https://lactic.fit) is a free, open-source app for structured cycling training.

```sh
brew install --cask blairj09/lactic/lactic
```

Lactic updates itself from inside the app, and `brew upgrade --cask lactic` works too.
`brew uninstall --cask lactic` removes the app; add `--zap` to also delete your Lactic data
on this Mac.

## Lactic Preview

```sh
brew install --cask blairj09/lactic/lactic@preview
```

Lactic Preview is a testing build rebuilt from every change to Lactic, so expect rough edges. It
installs beside Lactic as its own app (PREVIEW band on the icon) with its own data, and updates itself. The cask
always downloads the newest build from the [`preview` release](https://github.com/blairj09/lactic/releases/tag/preview).

## How the casks update

The `lactic` cask follows [Lactic's releases](https://github.com/blairj09/lactic/releases) automatically:
a workflow checks every two hours, tests the install on a Mac and updates `Casks/lactic.rb`.
`lactic@preview` needs no updates: it always points at the newest Preview build.
App source and issues live in [blairj09/lactic](https://github.com/blairj09/lactic).
