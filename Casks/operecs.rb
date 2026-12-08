cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.24.1"
  sha256 arm:   "16296b450f6bcd1b76988fc89941e9ff3a63fbedebab8206054a56645c65d692",
         intel: "fcb664481ca3b0cbfb7cd47822cdcd27e6e4f12962c34a6ed9660e24a7611aaf"

  url "https://github.com/ezzeldinzozz-svg/operecs-browser/releases/download/v#{version}/Operecs-#{version}#{arch}.dmg"
  name "Operecs"
  desc "Private, fast web browser built on Chromium"
  homepage "https://github.com/ezzeldinzozz-svg/operecs-browser"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Operecs.app"

  zap trash: [
    "~/Library/Application Support/Browser",
    "~/Library/Caches/Browser",
    "~/Library/Preferences/com.ezzeddinmagdy.browser.plist",
    "~/Library/Saved Application State/com.ezzeddinmagdy.browser.savedState",
  ]
end
