# tstapleton/tap

A [Homebrew](https://brew.sh) tap for my own tools. It has one formula:

- [drift](https://github.com/tstapleton/drift): shows what exists on this machine but nowhere else (local git work, dotfiles, and installed software).

Formulae build from source; there are no bottles.

## Install

```sh
brew install tstapleton/tap/drift
```

Or in a Brewfile:

```ruby
tap "tstapleton/tap"
brew "drift"
```

## How the formula is updated

Every push to drift's `main` cuts a release. drift's release job then rewrites the `url` and `sha256` lines in `Formula/drift.rb` to point at the new release's source tarball and pushes the change straight to this repo's `main`.

Don't edit `url` or `sha256` by hand. Edit `Formula/drift.rb` only to change how drift builds or is tested, and keep the `url` and `sha256` lines in the form described in [CLAUDE.md](CLAUDE.md).

## CI

On every push and pull request, CI runs on macOS (Apple Silicon): `brew style`, `brew audit --strict --online`, then a build from source and `brew test`. While `sha256` is the all-zeros placeholder (before drift's first release), the source URL doesn't exist yet, so the audit runs without `--online` and the build and test steps are skipped.
