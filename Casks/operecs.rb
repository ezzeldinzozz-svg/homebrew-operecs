cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.34.0"
  sha256 arm:   "10aab43a94a31c57957b166dc7e93bf603e1527e59b35796e6c101f2ad842a9f",
         intel: "b47e7f0df0ccb599fa57834765fe2883a2b5d0fb1dafd454d203dc469d28814f"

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
