cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.27.1"
  sha256 arm:   "d0aa2ad203d6bf0cf74ef36de0e851ac93159dc0df3c822bd2110f2347aad6a6",
         intel: "88ccd29268cd3039d163569003cdac879180223d89ebe36591e0fb9217a06ec2"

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
