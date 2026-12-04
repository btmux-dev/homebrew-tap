class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.234/btmux-aarch64-apple-darwin"
      sha256 "8d9dcf3252a0fce47965bad8b26a443a2f823d26fcbacf255d202a8628d811ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.234/btmux-aarch64-unknown-linux-gnu"
      sha256 "60b2e5f7787b218730c7c212a156ddff5e36210c1e4afa463061852368a174c6"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.234/btmux-x86_64-unknown-linux-gnu"
      sha256 "5c0663c7465c66de62b0b515404998617f77fc4c7e6abd0c3d7660b18b0e5b00"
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
