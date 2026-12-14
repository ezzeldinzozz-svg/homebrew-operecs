cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.24.2"
  sha256 arm:   "82d85f4915712a175dd2414e2352878799f02be94baf5338a16d281d99e73d4c",
         intel: "c6f2bce77ce5b95c47f0fc1b967fe6bd30846dab573f44cfa634533c296ffaa0"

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
