# homebrew-tap

Homebrew tap for [oodi](https://github.com/oodi-dev/oodi), a terminal
emulator and tmux-style session manager. See the
[docs](https://oodi-dev.github.io/oodi/start/installation/) for more.

```sh
brew install --cask oodi-dev/tap/oodi   # desktop app (Apple Silicon macOS)
brew install oodi-dev/tap/oodi          # server and CLI (Apple Silicon macOS, Linux)
```

The desktop app is signed and notarized.

oodi was called btmux. `brew upgrade` moves btmux installs over; see
[Moving from btmux](https://github.com/oodi-dev/oodi/releases/tag/v0.0.246)
first.

The oodi release workflow updates the formula and cask with
[`scripts/update-homebrew-tap.sh`](https://github.com/oodi-dev/oodi/blob/main/scripts/update-homebrew-tap.sh).
