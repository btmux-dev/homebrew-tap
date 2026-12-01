class Btmux < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/btmux-dev/btmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.228/btmux-aarch64-apple-darwin"
      sha256 "ca8bc5cb719c73ddefd6abecb0d26abe84ce54a1ab6ec6c85308545a6e9edc04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.228/btmux-aarch64-unknown-linux-gnu"
      sha256 "09cbbd3c38b657b66c2046eec85802071be0479269d2a4a0f7c90cb765cc06fe"
    end
    on_intel do
      url "https://github.com/btmux-dev/btmux/releases/download/v0.0.228/btmux-x86_64-unknown-linux-gnu"
      sha256 "a545680a779dfaac165fb9c4bd2fada406d835e83a73e7c4bc4611c289cd401b"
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
