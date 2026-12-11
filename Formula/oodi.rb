class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.248/oodi-aarch64-apple-darwin"
      sha256 "5a146a1f9d0710a9f2c61a7097f6aa850f90d9bd0e32cfd10e2ffd05ac2f07a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.248/oodi-aarch64-unknown-linux-gnu"
      sha256 "da3ba48a44858fed8ae67a2f9098b5aa09691acb36c9f84d74be9357e39153d5"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.248/oodi-x86_64-unknown-linux-gnu"
      sha256 "26fe026a999488e8e2d880b69f47867f745e54f33a419ac88249af5a121467d5"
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
