cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.30.0"
  sha256 arm:   "71b479ba8135101258dfd316c687022cd92f133fd132740c1b29ddec4bfc1d56",
         intel: "7ac9a04fc34f1421c3d1e0ab00ca3ed144423f889ae9c619b322a0a6e728f08d"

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
