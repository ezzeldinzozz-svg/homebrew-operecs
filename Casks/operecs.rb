cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.25.0"
  sha256 arm:   "4ba90203c15cc0cb5545850e7c2107062dc477ffd3f12575ae567b87ac583f25",
         intel: "a5805ebfc8b010fad51f867c930594c079ef684e4cda750a10421dab4c255813"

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
