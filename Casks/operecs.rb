cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.36.2"
  sha256 arm:   "fbcaaf0858969e13e1cd09b9d41e0c355eff630f58c26a0d835169a1a867d61e",
         intel: "77f564908af0f5c25d9a02f44716207a572b5b7745bd0e1ee44319546e42076d"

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
