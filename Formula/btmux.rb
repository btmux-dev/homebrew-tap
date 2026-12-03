class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.232/btmux-aarch64-apple-darwin"
      sha256 "5ad3a2c2cf32c0487dcf76f6326bc73ee71a2fd27f6f6dfb9e19d3dd729651dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.232/btmux-aarch64-unknown-linux-gnu"
      sha256 "fa0905b5e9aed2a2a1c4688e9cec7902164043e979d1af747c4eeb13055b00bf"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.232/btmux-x86_64-unknown-linux-gnu"
      sha256 "df16100bf8312808b761521b2be15896b7fa2dfa767df564dc56afcf3c2804c8"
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
