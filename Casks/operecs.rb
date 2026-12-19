cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.27.0"
  sha256 arm:   "063d57c18719805c4d7e925ad18063927cb67376a3e45d3b0782984d3e8a9ec4",
         intel: "0db20fb0cf7ed6046a5d09d44cfc61d771ada75652c98c957b6434bc0ddd91cf"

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
