class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.237/btmux-aarch64-apple-darwin"
      sha256 "a4d807980181da4e9b0caa6085ed5c2d6a8900225325e27eba4e759fc34d045f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.237/btmux-aarch64-unknown-linux-gnu"
      sha256 "07be53ad38165e018750c034b3155b536938d3a805bedf60df8215344bba1fe6"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.237/btmux-x86_64-unknown-linux-gnu"
      sha256 "e1986ca26b0de5997a6fede200578dced0337a9ec08f303f6d8dda73790c9317"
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
