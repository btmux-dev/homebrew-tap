class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.249/oodi-aarch64-apple-darwin"
      sha256 "238def6fc6a9dd7fe66c87f68fe9d6c36243b4a984e1147c7759fadf0da84dfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.249/oodi-aarch64-unknown-linux-gnu"
      sha256 "d9f9d0454a7b7fa43cedcf5c1150e8a99bf86bebbfeec5704518fcc17190c3da"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.249/oodi-x86_64-unknown-linux-gnu"
      sha256 "e8e7e7ded35299375b66cd1d3b4f0c55bcae5daf71c3b9b43a8e8f061e62ddfa"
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
