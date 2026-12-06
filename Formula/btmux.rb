class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.240/btmux-aarch64-apple-darwin"
      sha256 "4dbdb3baa77355c4898571c1203ec5c5ef7110798b2ae21ae880e769d37d3fbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.240/btmux-aarch64-unknown-linux-gnu"
      sha256 "34fe45d7b8aaf29438c483680c6a55b7e25ac565be5fb434a02a945e971659e4"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.240/btmux-x86_64-unknown-linux-gnu"
      sha256 "3ad6d9800ecc7f3257add6afd85a3c9e18f93a05cb346685dd2439b14b33cdd7"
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
