class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.239/btmux-aarch64-apple-darwin"
      sha256 "ac33c29ef7e2f49c7a33e5bdba6db7a14337c8d47d68a5909cc73ba4df28d66d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.239/btmux-aarch64-unknown-linux-gnu"
      sha256 "b6d203a976e453ce5f5eedaa2ff7b2a8629e7dba33c36c3c52124b4f264264fc"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.239/btmux-x86_64-unknown-linux-gnu"
      sha256 "d8a77e382d606e6d1667283e1866a3cf6088944bca2da23c1be548925eb85cc0"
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
