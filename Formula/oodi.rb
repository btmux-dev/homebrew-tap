class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.247/oodi-aarch64-apple-darwin"
      sha256 "b04ac9678f2a37aa151798cfd0ab59b1ab08191d3ede2a71e0271e76c3f3fba2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.247/oodi-aarch64-unknown-linux-gnu"
      sha256 "d1bf8486963eb379736ea52bf367de2fff31ab824e710a127bcf811b057a2596"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.247/oodi-x86_64-unknown-linux-gnu"
      sha256 "e2ad1eb0344605e78bc0535c5ba70638449e20769b67b5470a5f9a8293e2d9f3"
    end
  end

  def install
    bin.install Dir["oodi-*"].first => "oodi"
  end

  def caveats
    <<~EOS
      The oodi cask installs this command too; install only one of them.
      A running background service keeps the old version until restarted:
        oodi restart
      If you installed it with an older oodi, re-run `oodi install` once so
      it follows future upgrades.
      Coming from btmux: its service and agent hooks stay behind. See
        https://github.com/oodi-dev/oodi/blob/main/CHANGELOG.md
      for moving your sessions and config over.
    EOS
  end

  test do
    assert_match "Browser-based tmux", shell_output("#{bin}/oodi --help")
  end
end
