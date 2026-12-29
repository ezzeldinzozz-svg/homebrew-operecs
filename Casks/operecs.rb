cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.36.4"
  sha256 arm:   "487d5511d0625c2826b5a5d8152fd55a8f00ce862b7be47d35e0c84784863eb7",
         intel: "801eb305240ba1fa4fe421c27fe9f30a71eaede77bb76b99abef997d83e20af2"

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
