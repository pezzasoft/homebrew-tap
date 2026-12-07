cask "markaround" do
  version "0.1.0"
  sha256 "488426bb841e9ebd3e7c6c9984058f6e1c11c95abd6483c6ba5a14cc107cae53"

  url "https://github.com/mlperrott/mark-around/releases/download/v#{version}/MarkAround-#{version}-macos-universal.dmg"
  name "MarkAround"
  desc "Fast native Markdown editor with lossless saves and an Agent CLI"
  homepage "https://mlperrott.github.io/mark-around/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "MarkAround.app"
  binary "#{appdir}/MarkAround.app/Contents/MacOS/markaround"

  zap trash: [
    "~/Library/Application Support/MarkAround",
    "~/Library/Application Support/markaround",
    "~/Library/Caches/markaround",
    "~/Library/Preferences/com.pezzasoft.mark-around.plist",
    "~/Library/Saved Application State/com.pezzasoft.mark-around.savedState",
  ]
end
