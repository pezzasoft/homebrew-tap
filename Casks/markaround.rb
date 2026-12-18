cask "markaround" do
  version "0.1.7"
  sha256 "a95692ba2f39b66ec54c4bde2cf25f18fd3bdd33bcccf8d634a406daa3ad65c3"

  url "https://github.com/mlperrott/mark-around/releases/download/v#{version}/MarkAround-#{version}-macos-universal.dmg"
  name "MarkAround"
  desc "Fast native Markdown editor with lossless saves and an Agent CLI"
  homepage "https://markaround.app/"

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
