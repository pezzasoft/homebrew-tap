cask "markaround" do
  version "0.1.5"
  sha256 "6a98547def29fb42d9630fef99de26a4ee837e36c4e0560ac12ff2dd43b29259"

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
