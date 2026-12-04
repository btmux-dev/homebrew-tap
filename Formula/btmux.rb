class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.236/btmux-aarch64-apple-darwin"
      sha256 "1c04335cf3c1d8718565380c3b231f97ba9d9b11e36a8f732d52ec8cc3a543b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.236/btmux-aarch64-unknown-linux-gnu"
      sha256 "578c5e6ee5c2d9341ff62e8efdd8aed0630503217ef9faac95cfe116742b9f97"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.236/btmux-x86_64-unknown-linux-gnu"
      sha256 "6137f3b982548eca5dbd3658c5a948fe6aa40b759a3760e9ba2f283ee4e1a456"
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
