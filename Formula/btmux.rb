class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.227/btmux-aarch64-apple-darwin"
      sha256 "e1c0b468e36d2c68f6a65bcdf8c282d040e96beb647a8b2e21cd02f08eb627bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.227/btmux-aarch64-unknown-linux-gnu"
      sha256 "6dc7a1c9688fb86db22987f6450be6cc091ea66f3d1c78958a11ad35be17ee26"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.227/btmux-x86_64-unknown-linux-gnu"
      sha256 "a524245d27f1bd7b50bff4714979fa431a9ddb9d387adaac0e9ce1fc5cf40b78"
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
