cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.29.0"
  sha256 arm:   "7932b39eea96ed9145884dd1bb439e4bdde77b7f615eb143dc3b9d04a9748c95",
         intel: "b57336c125d4edee6d8fec3b6084cdd288feaef1fc5a568739176ded85f49920"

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
