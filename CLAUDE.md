# homebrew-tap

Tom's Homebrew tap (`tstapleton/tap`). It holds one source-only formula, `Formula/drift.rb`, for [drift](https://github.com/tstapleton/drift) (cloned at `~/code/tstapleton/drift`). No bottles, no prebuilt binaries.

## The formula-update contract

drift's CI (`release` job in drift's `.github/workflows/ci.yml`) runs on every push to drift's `main`. It tags `vX.Y.Z`, creates a GitHub release, checks out this repo with a fine-grained token (`HOMEBREW_TAP_TOKEN` secret in the drift repo), and runs, on Ubuntu with GNU sed:

```sh
sed -i "s|^  url \".*\"$|  url \"$url\"|; s|^  sha256 \".*\"$|  sha256 \"$sha\"|" Formula/drift.rb
git commit -am "drift $VERSION" && git push
```

So:

- `Formula/drift.rb` must keep exactly one `url "..."` line and exactly one `sha256 "..."` line, each indented exactly two spaces, with nothing after the closing quote (no trailing comment). Don't add a `resource`, `head`, or `stable do` block that has its own `url`/`sha256` at two-space indentation, and don't rename or move the file.
- `main` must accept direct pushes from that token. Never add a branch rule or ruleset that requires pull requests, status checks, or signed commits on `main`.
- Don't hand-edit `url` or `sha256`. Edit the formula only to change how drift builds or is tested.
- The `sha256` all-zeros placeholder is there until drift's first release (v0.1.0). While it's present, the source URL 404s, so CI audits without `--online` and skips the build and test. Locally, `brew audit --online` fails with "source URL ... is not reachable (HTTP status code 404)" until then; that's expected.

CI checks the first rule (the "Check release-job contract" step in `.github/workflows/tests.yml`).

## Rules

- Machine: macOS on Apple Silicon. Commands run locally must work with BSD tools (no GNU-only flags).
- Pin every GitHub Action to a full commit SHA with the version as a comment: `uses: owner/action@<full sha> # vX.Y.Z`. Never a bare tag.
- drift requires Rust 1.100 (`rust-version` in its `Cargo.toml`); the formula builds with Homebrew's `rust`. If drift raises its `rust-version` above Homebrew's `rust`, the build breaks.

## Before calling anything done

Tap this checkout (`ln -s ~/code/tstapleton/homebrew-tap "$(brew --repository)/Library/Taps/tstapleton/homebrew-tap"` if it isn't tapped yet), then:

```sh
brew style tstapleton/tap
brew audit --strict --online tstapleton/tap/drift
```

Once `sha256` is real, also:

```sh
brew install --build-from-source tstapleton/tap/drift
brew test tstapleton/tap/drift
```
