class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.245/btmux-aarch64-apple-darwin"
      sha256 "36fdf7febc635d1a72224e2208c1cf5d1f2048b052c5a54be95cf095bcd03c7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.245/btmux-aarch64-unknown-linux-gnu"
      sha256 "99095bf905deea34d4192517d41f279bac608a8ae2c199a54afea77d1f5faa66"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.245/btmux-x86_64-unknown-linux-gnu"
      sha256 "94569528eef00f070243f66b0e63244b4f7048fd4953658cf1bbd8dce021ea6d"
    end
  end

  def install
    bin.install Dir["btmux-*"].first => "btmux"
  end

  def caveats
    <<~EOS
      The btmux cask installs this command too; install only one of them.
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
