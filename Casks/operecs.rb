cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.26.2"
  sha256 arm:   "61b383278fd1574d2ff041a17de9d981215959322fe399fa9b2641d0cf200683",
         intel: "5474cc6f0f2d39fb05f1897cc2b8cc5b04ab152bd3a295545ac5516d98eb01eb"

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
