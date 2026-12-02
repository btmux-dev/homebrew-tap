class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.230/btmux-aarch64-apple-darwin"
      sha256 "356d267ee3d0f7d1f226eb3c9c55b40e193433da6c7c961363fe7aef907d5cd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.230/btmux-aarch64-unknown-linux-gnu"
      sha256 "2bbba3a5b20d53a49d3bef4bca737712781bd1aa46530d0b72a8b38c47d3182d"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.230/btmux-x86_64-unknown-linux-gnu"
      sha256 "ed0c6eb9c86058334a47b4c7066203e27be8c742351d598494a08bc948197f67"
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
