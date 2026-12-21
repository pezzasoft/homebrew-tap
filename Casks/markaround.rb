cask "markaround" do
  version "0.1.8"
  sha256 "496d2f610190cbaadb932314fde72dcbba2d1cd8a2425ff6dd306641eb0db0b0"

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
