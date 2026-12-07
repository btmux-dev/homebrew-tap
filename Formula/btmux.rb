class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.242/btmux-aarch64-apple-darwin"
      sha256 "005159388b9ce2e660d41eeb2f784f8886875d8c6c5ae0ef4047e41d0e50c600"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.242/btmux-aarch64-unknown-linux-gnu"
      sha256 "bb1e6cfedcae66994e090dbdf07fd7fbda8a19745551762d8cb7d641ce811501"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.242/btmux-x86_64-unknown-linux-gnu"
      sha256 "b2012ffd58251759eeafb05a333ed444f5341b414bb954238b0bb1632a2a8119"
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
