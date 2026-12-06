class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.241/btmux-aarch64-apple-darwin"
      sha256 "896abecdf8fb69433186245c6f4ef6b38293bd9835eca680b8ade1719dbf08f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.241/btmux-aarch64-unknown-linux-gnu"
      sha256 "04cfd51a321079abec09e3ab05517137d87cff7e432a06d04bc3923224484d5b"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.241/btmux-x86_64-unknown-linux-gnu"
      sha256 "c1c916096d5b468d3704066af6c71ec4357bf7ce8e1f07177da94a25c4ed6f2d"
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
