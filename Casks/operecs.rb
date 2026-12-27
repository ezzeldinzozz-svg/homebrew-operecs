cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.31.0"
  sha256 arm:   "4ef0188e980d56d3631c1044aee1710d70b028283f8636670a2d22ba56495b64",
         intel: "e7d48c002bb3f2f2639000b153df82e96f435e1d33ec473c7ffc8e18b4c2c72a"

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
