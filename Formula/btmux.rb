class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.233/btmux-aarch64-apple-darwin"
      sha256 "08146228b751f6ddd9bbb59adbff610c05504a841f9a3e75a3944ea4d80bc2d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.233/btmux-aarch64-unknown-linux-gnu"
      sha256 "dcfc0860bdf2d46593c7ff92fb6eddec1b3feef6d826876f5c31a9aa5780675e"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.233/btmux-x86_64-unknown-linux-gnu"
      sha256 "e6e677e563fe1152b295ca6238ba2306b19619c9b97efa943d8b69690849c56a"
    end
  end

  def install
    bin.install Dir["btmux-*"].first => "btmux"
  end

  def caveats
    <<~EOS
      A running background service keeps the old version until restarted:
        btmux restart
      If you installed it with an older btmux, re-run `btmux install` once so
      it follows future upgrades.
    EOS
  end

  test do
    assert_match "Browser-based tmux", shell_output("#{bin}/btmux --help")
  end
end
