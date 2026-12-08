class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.244/btmux-aarch64-apple-darwin"
      sha256 "e75747ff9865a1abcb29237c6a7446f10f56339a2eab087be26574304737da9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.244/btmux-aarch64-unknown-linux-gnu"
      sha256 "a0145dfd8c036dffbe333fd1aedea160baebfe30a359e7dd5a20dd0a420f804f"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.244/btmux-x86_64-unknown-linux-gnu"
      sha256 "3b11f6ea451cd64007ac4ecbc80332e1875a04816ad1a6c16021671c3e934979"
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
