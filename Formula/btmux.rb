class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.231/btmux-aarch64-apple-darwin"
      sha256 "c996b27af304cce19bd69f09419d8fd43036c95a407ee2ebb48516180920a4cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.231/btmux-aarch64-unknown-linux-gnu"
      sha256 "59d89c5e92e78a5d8d114e067652490f81c13a7078f600e802693f028cba609c"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.231/btmux-x86_64-unknown-linux-gnu"
      sha256 "1f715419877d7c990e11acb7933db18016a70d7cd16d31f856a50a797a03a1cf"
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
