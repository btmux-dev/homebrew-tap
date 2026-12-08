class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.243/btmux-aarch64-apple-darwin"
      sha256 "cc65c5a0393bcba85afd35ec0401c774d026d2dbee528c14bbd3b3f34bdd0ffd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.243/btmux-aarch64-unknown-linux-gnu"
      sha256 "4bb1a2a4a0b66645d7788cc949e600b3c6e5bfe95a8e033459d8f839e4ab72db"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.243/btmux-x86_64-unknown-linux-gnu"
      sha256 "389a3352dae73164ed35eaca35d22b44c2a39a7bf90e7dc1b0796a67cc462092"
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
