cask "markaround" do
  version "0.1.1"
  sha256 "ad5dbefadf3ab7182af302804b2ac37a5448d35e10670c45b8d8c76ec5d8fe47"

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
