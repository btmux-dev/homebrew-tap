cask "btmux" do
  version "0.0.244"
  sha256 "592be19a28ded294782c667daeb26707f07a1e423dd9ca8fec4c159fad55fc0b"

  url "https://github.com/btmux-dev/btmux/releases/download/v#{version}/btmux-desktop-aarch64-apple-darwin.zip"
  name "btmux"
  desc "Desktop client for btmux"
  homepage "https://github.com/btmux-dev/btmux"

  depends_on arch: :arm64
  depends_on :macos

  app "btmux.app"
  binary "#{appdir}/btmux.app/Contents/MacOS/btmux"

  zap trash: [
    "~/Library/Application Support/btmux-desktop",
    "~/Library/Application Support/com.btmux.desktop",
    "~/Library/Caches/btmux-desktop",
    "~/Library/Caches/com.btmux.desktop",
    "~/Library/WebKit/btmux-desktop",
    "~/Library/WebKit/com.btmux.desktop",
  ]
end
