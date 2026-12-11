class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.246/oodi-aarch64-apple-darwin"
      sha256 "69a4468d9f2c1c3c90447adbe1f155226195d48c5a035eb3b60ceff2532549c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.246/oodi-aarch64-unknown-linux-gnu"
      sha256 "389815d810daf124e05a1c7ce4db7bae47d93d4c0e5f4b94d3e1d3b9fdc26ba2"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.246/oodi-x86_64-unknown-linux-gnu"
      sha256 "30f9b84acdffd140d93782cb636a5838a30857218f2e669392836b9e8e49d03b"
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
