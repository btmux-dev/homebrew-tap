cask "btmux" do
  version "0.0.245"
  sha256 "b4b4b0c3210787ea6d865c5c4355efbd2980f7c9b0ec0c5532be545033cc5ad7"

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
