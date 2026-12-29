cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.36.3"
  sha256 arm:   "294a2285ca743961acf464458d9f86ae375c02e71b27215fd2cc76065287a74c",
         intel: "81ab8ee6089b06e58271c85c70eecbf63402efaf84aaedb0f707f5f62abf989a"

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
